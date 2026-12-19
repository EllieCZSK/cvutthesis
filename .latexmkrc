# latexmk settings for cvutthesis.
#   latexmk               build thesis.pdf with LuaLaTeX
#   latexmk -xelatex      build with XeLaTeX instead
#   latexmk -pvc          rebuild on every save
#   latexmk -c / -C       delete auxiliary files / also the PDF
# At the end of every build, the warnings from the last LaTeX run are listed.

@default_files = ('thesis.tex');
$pdf_mode = 4;                    # LuaLaTeX
$aux_dir  = 'build';              # .aux, .log, ... go here
$out_dir  = '.';                  # the PDF stays next to thesis.tex

my $flags = '-interaction=nonstopmode -halt-on-error -file-line-error -synctex=1';
$lualatex = "lualatex $flags %O %S";
$xelatex  = "xelatex $flags %O %S";
$bibtex_use = 2;                  # run biber when needed

# Index: upmendex with sorting for the thesis language (Czech "ch" after "h").
# The language is read from the \documentclass options of the main file.
my $index_locale = 'cs';
if (open(my $fh, '<', $default_files[0])) {
	local $/;
	my ($opts) = <$fh> =~ /\\documentclass\[([^\]]*)\]/;
	close($fh);
	$opts //= '';
	$index_locale = 'en' if $opts =~ /(^|,)\s*english\s*(,|$)/;
	$index_locale = 'sk' if $opts =~ /(^|,)\s*slovak\s*(,|$)/;
}
$makeindex = 'internal cvut_index %S %D';
sub cvut_index {                  # latexmk runs this inside the build folder
	my ($src, $dest) = @_;
	if (-z $src) {                # no \index entries: write an empty index
		open(my $fh, '>', $dest) or return 1;
		close($fh);
		return 0;
	}
	open(my $st, '>', 'index.ist') or return 1;
	print $st "headings_flag 1\nheading_prefix \"\\\\section*\\{\"\nheading_suffix \"\\}\"\n",
	          "icu_locale \"$index_locale\"\n";
	close($st);
	return system('upmendex', '-q', '-s', 'index.ist', '-o', $dest, $src);
}

# Warning report, printed when latexmk finishes.
# Known harmless messages that are left out of the report:
our @ignored_warnings = (
	# XeLaTeX + \DocumentMetadata always says this, even with tagging off
	qr/tagpdf Warning: engine\/output mode xetex doesn't support interword/,
);
END {
	foreach my $log (glob("$aux_dir/*.log")) {
		open(my $fh, '<', $log) or next;
		my @lines = <$fh>;
		close($fh);
		my @found;
		for (my $i = 0; $i < @lines; $i++) {
			next unless $lines[$i] =~ /Warning|Overfull|Underfull/;
			my $msg = $lines[$i];
			# TeX wraps log lines at 79 characters; package warnings continue with "(package)"
			while ($i + 1 < @lines
			       && ($lines[$i] =~ /^.{79}\r?$/ || $lines[$i + 1] =~ /^\(\S+\)\s/)) {
				$msg .= $lines[++$i];
			}
			$msg =~ s/^(.{79})\r?\n/$1/mg;
			push @found, $msg unless grep { $msg =~ $_ } @ignored_warnings;
		}
		if (@found) {
			print "\n=== ", scalar(@found), " warning(s) in $log ===\n", join('', @found);
		} else {
			print "\n=== No warnings in $log ===\n";
		}
	}
}
