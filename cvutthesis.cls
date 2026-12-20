% cvutthesis.cls -- thesis class for the Czech Technical University in Prague (ČVUT)
%
% Compile with LuaLaTeX (default) or XeLaTeX, e.g. `latexmk` or `latexmk -xelatex`.
% All user-facing commands are listed in README.md; thesis.tex shows them in use.
%
% Class options:
%   czech | english | slovak   main language of the thesis (default czech)
%   second=<language>          language of the second abstract
%                              (default english, or czech for english theses)
%   oneside                    one-sided layout for reading on screen (default two-sided)
%   draft                      marks overfull lines, skips images
\NeedsTeXFormat{LaTeX2e}[2024/06/01]
\ProvidesClass{cvutthesis}[2026/12/19 v1.0 Thesis class for CTU in Prague]

\RequirePackage{iftex}
\RequireTUTeX % LuaLaTeX or XeLaTeX only: fonts are OpenType via fontspec

%%% OPTIONS ---------------------------------------------------------------------

\def\cvut@main{czech}
\let\cvut@second\@empty
\DeclareKeys[cvut]{
  czech.code   = \def\cvut@main{czech},
  english.code = \def\cvut@main{english},
  slovak.code  = \def\cvut@main{slovak},
  second.store = \cvut@second,
}
\DeclareUnknownKeyHandler[cvut]{\PassOptionsToClass{#1}{book}}
\ProcessKeyOptions[cvut]
\ifx\cvut@second\@empty % not given (a .store key starts out empty)
  \def\cvut@second{english}
  \def\@tempa{english}\ifx\cvut@main\@tempa \def\cvut@second{czech}\fi
\fi

\LoadClass[a4paper,11pt]{book}

%%% LANGUAGE STRINGS -----------------------------------------------------------
% \cvutname{key} gives the string in the current language (falls back to the main one).
% \cvut@def{key}{czech}{english}{slovak}

\newcommand\cvutname[1]{%
  \ifcsname cvut@\languagename @#1\endcsname
    \csname cvut@\languagename @#1\endcsname
  \else
    \csname cvut@\cvut@main @#1\endcsname
  \fi}
\def\cvut@def#1#2#3#4{%
  \@namedef{cvut@czech@#1}{#2}%
  \@namedef{cvut@english@#1}{#3}%
  \@namedef{cvut@slovak@#1}{#4}}

\cvut@def{university}{České vysoké učení technické v~Praze}{Czech Technical University in Prague}{České vysoké učení technické v~Praze}
\cvut@def{typeB}{Bakalářská práce}{Bachelor's Thesis}{Bakalárska práca}
\cvut@def{typeM}{Diplomová práce}{Master's Thesis}{Diplomová práca}
\cvut@def{typeD}{Disertační práce}{Doctoral Thesis}{Dizertačná práca}
\cvut@def{supervisor}{Vedoucí práce}{Supervisor}{Vedúci práce}
\cvut@def{supervisorD}{Školitel}{Supervisor}{Školiteľ}
\cvut@def{consultant}{Konzultant}{Supervisor–specialist}{Konzultant}
\cvut@def{programme}{Studijní program}{Study programme}{Študijný program}
\cvut@def{specialisation}{Specializace}{Specialisation}{Špecializácia}
\cvut@def{keywords}{Klíčová slova}{Keywords}{Kľúčové slová}
\cvut@def{titletranslation}{Překlad názvu}{Title translation}{Preklad názvu}
\cvut@def{acknowledgements}{Poděkování}{Acknowledgements}{Poďakovanie}
\cvut@def{declaration}{Prohlášení}{Declaration}{Prehlásenie}
\cvut@def{abstract}{Abstrakt}{Abstract}{Abstrakt}
\cvut@def{abbreviations}{Seznam zkratek}{List of Abbreviations}{Zoznam skratiek}
\cvut@def{city}{Praha}{Prague}{Praha}
\cvut@def{signedin}{V~Praze dne}{In Prague on}{V~Prahe dňa}
\cvut@def{theorem}{Věta}{Theorem}{Veta}
\cvut@def{lemma}{Lemma}{Lemma}{Lema}
\cvut@def{corollary}{Důsledek}{Corollary}{Dôsledok}
\cvut@def{definition}{Definice}{Definition}{Definícia}
\cvut@def{example}{Příklad}{Example}{Príklad}
\cvut@def{remark}{Poznámka}{Remark}{Poznámka}

% Faculties and institutes (\faculty{F3}); proper names, so Slovak = Czech
\cvut@def{facF1}{Fakulta stavební}{Faculty of Civil Engineering}{Fakulta stavební}
\cvut@def{facF2}{Fakulta strojní}{Faculty of Mechanical Engineering}{Fakulta strojní}
\cvut@def{facF3}{Fakulta elektrotechnická}{Faculty of Electrical Engineering}{Fakulta elektrotechnická}
\cvut@def{facF4}{Fakulta jaderná a~fyzikálně inženýrská}{Faculty of Nuclear Sciences and Physical Engineering}{Fakulta jaderná a~fyzikálně inženýrská}
\cvut@def{facF5}{Fakulta architektury}{Faculty of Architecture}{Fakulta architektury}
\cvut@def{facF6}{Fakulta dopravní}{Faculty of Transportation Sciences}{Fakulta dopravní}
\cvut@def{facF7}{Fakulta biomedicínského inženýrství}{Faculty of Biomedical Engineering}{Fakulta biomedicínského inženýrství}
\cvut@def{facF8}{Fakulta informačních technologií}{Faculty of Information Technology}{Fakulta informačních technologií}
\cvut@def{facKU}{Kloknerův ústav}{Klokner Institute}{Kloknerův ústav}
\cvut@def{facCIIRC}{Český institut informatiky, robotiky a~kybernetiky}{Czech Institute of Informatics, Robotics and Cybernetics}{Český institut informatiky, robotiky a~kybernetiky}
\cvut@def{facMUVS}{Masarykův ústav vyšších studií}{Masaryk Institute of Advanced Studies}{Masarykův ústav vyšších studií}

% Months: number, Czech nominative/genitive, English, Slovak nominative/genitive
\def\cvut@months#1#2#3#4#5#6{%
  \cvut@def{month#1}{#2}{#4}{#5}\cvut@def{monthg#1}{#3}{#4}{#6}}
\cvut@months{1}{leden}{ledna}{January}{január}{januára}
\cvut@months{2}{únor}{února}{February}{február}{februára}
\cvut@months{3}{březen}{března}{March}{marec}{marca}
\cvut@months{4}{duben}{dubna}{April}{apríl}{apríla}
\cvut@months{5}{květen}{května}{May}{máj}{mája}
\cvut@months{6}{červen}{června}{June}{jún}{júna}
\cvut@months{7}{červenec}{července}{July}{júl}{júla}
\cvut@months{8}{srpen}{srpna}{August}{august}{augusta}
\cvut@months{9}{září}{září}{September}{september}{septembra}
\cvut@months{10}{říjen}{října}{October}{október}{októbra}
\cvut@months{11}{listopad}{listopadu}{November}{november}{novembra}
\cvut@months{12}{prosinec}{prosince}{December}{december}{decembra}

%%% THESIS DATA ----------------------------------------------------------------
% Two-argument commands take {main language}{second language}.

\renewcommand\title[2]{\gdef\@title{#1}\gdef\cvut@title@second{#2}}
\newcommand\subtitle[2]{\gdef\cvut@subtitle{#1}\gdef\cvut@subtitle@second{#2}}
\newcommand\department[2]{\gdef\cvut@department{#1}\gdef\cvut@department@second{#2}}
\newcommand\programme[2]{\gdef\cvut@programme{#1}\gdef\cvut@programme@second{#2}}
\newcommand\specialisation[2]{\gdef\cvut@specialisation{#1}\gdef\cvut@specialisation@second{#2}}
\newcommand\keywords[2]{\gdef\cvut@keywords{#1}\gdef\cvut@keywords@second{#2}}
\newcommand\supervisor[1]{\gdef\cvut@supervisor{#1}}
\newcommand\consultant[1]{\gdef\cvut@consultant{#1}}
\newcommand\faculty[1]{\gdef\cvut@faculty{#1}}
\newcommand\thesistype[1]{\gdef\cvut@type{#1}}
\newcommand\assignment[1]{\gdef\cvut@assignment{#1}}
\newcommand\submissiondate[3]{%
  \xdef\cvut@day{\number#1}\xdef\cvut@month{\number#2}\xdef\cvut@year{\number#3}}

\let\cvut@title@second\@empty
\let\cvut@subtitle\@empty \let\cvut@subtitle@second\@empty
\let\cvut@department\@empty \let\cvut@department@second\@empty
\let\cvut@programme\@empty \let\cvut@programme@second\@empty
\let\cvut@specialisation\@empty \let\cvut@specialisation@second\@empty
\let\cvut@keywords\@empty \let\cvut@keywords@second\@empty
\let\cvut@supervisor\@empty \let\cvut@consultant\@empty
\let\cvut@assignment\@empty
\def\cvut@faculty{F3}
\def\cvut@type{B}
\submissiondate{\day}{\month}{\year}

% \cvut@pick{main-language value}{second-language value}, by the current language
\ExplSyntaxOn
\cs_new:Npn \cvut@pick #1#2 { \str_if_eq:eeTF { \languagename } { \cvut@main } {#1} {#2} }
\cs_new:Npn \cvut@ifenglish #1#2 { \str_if_eq:eeTF { \languagename } { english } {#1} {#2} }
\cs_new:Npn \cvut@ifdoctoral #1 { \str_if_eq:eeT { \cvut@type } { D } {#1} }
\cs_new:Npn \cvut@langcode { \str_case:onF { \cvut@main } { {czech}{cs} {slovak}{sk} } {en} }
\ExplSyntaxOff

% Known codes (F3, B, ...) are translated, anything else is printed as written
\newcommand\cvut@facultyname{%
  \ifcsname cvut@czech@fac\cvut@faculty\endcsname \cvutname{fac\cvut@faculty}\else\cvut@faculty\fi}
\newcommand\cvut@typename{%
  \ifcsname cvut@czech@type\cvut@type\endcsname \cvutname{type\cvut@type}\else\cvut@type\fi}
\newcommand\cvut@supervisorname{%
  \cvutname{supervisor\cvut@ifdoctoral{D}}}
\newcommand\cvut@fulldate{%
  \cvut@ifenglish{\cvut@day~\cvutname{monthg\cvut@month}~\cvut@year}%
                 {\cvut@day.~\cvutname{monthg\cvut@month}~\cvut@year}}

%%% LANGUAGES ------------------------------------------------------------------
% babel goes before unicode-math: Czech makes "-" active, which breaks XeLaTeX otherwise

\RequirePackage[\cvut@second, main=\cvut@main]{babel}
% Non-breaking space after Czech/Slovak one-letter words (k, s, v, z, o, u, a, i)
\ifLuaTeX \RequirePackage{luavlna} \else \RequirePackage{xevlna} \fi

%%% FONTS AND COLOURS ----------------------------------------------------------

\RequirePackage{amsmath}
\RequirePackage{amsthm}
\RequirePackage{fontspec}
% With \DocumentMetadata, LaTeX patches unicode-math with LuaTeX-only primitives
% (\frac breaks on XeLaTeX); skip that patch on XeLaTeX.
\ifXeTeX\@ifpackageloaded{latex-lab-testphase-math}{%
  \RemoveFromHook{package/unicode-math/after}[latex-lab-testphase-math]}{}\fi
\RequirePackage{unicode-math}

% Body: Libertinus (loaded by file name, so it works the same on both engines)
\setmainfont{LibertinusSerif}[
  Extension = .otf, UprightFont = *-Regular, ItalicFont = *-Italic,
  BoldFont = *-Semibold, BoldItalicFont = *-SemiboldItalic]
\setmathfont{LibertinusMath-Regular.otf}
\setmonofont{SourceCodePro}[
  Extension = .otf, UprightFont = *-Regular, ItalicFont = *-RegularIt,
  BoldFont = *-Semibold, BoldItalicFont = *-SemiboldIt, Scale = MatchLowercase]

% Headings: CTU's Technika from fonts/ (not redistributable, download it via INFOREK);
% without it, Libertinus Sans.
\IfFileExists{fonts/Technika-Regular.ttf}{%
  \setsansfont{Technika}[
    Path = fonts/, Extension = .ttf, UprightFont = *-Regular, ItalicFont = *-Italic,
    BoldFont = *-Bold, BoldItalicFont = *-BoldItalic]
}{%
  \setsansfont{LibertinusSans}[
    Extension = .otf, UprightFont = *-Regular, ItalicFont = *-Italic,
    BoldFont = *-Bold, BoldItalicFont = *-Bold]
}

\RequirePackage{xcolor}
\definecolor{cvutblue}{HTML}{0065BD}  % CTU blue (Pantone 300); RGB keeps PDF/A valid
\definecolor{cvutgray}{HTML}{6E6E6E}
\definecolor{cvutlight}{HTML}{EEF4FB} % code background

\RequirePackage{graphicx}
\graphicspath{{figures/}}
\RequirePackage[nopatch=item]{microtype} % the \item patch clashes with Czech babel

%%% PAGE LAYOUT ----------------------------------------------------------------

\RequirePackage[textwidth=145mm, hmarginratio=3:2, top=30mm, bottom=35mm,
  headheight=14pt, headsep=10mm, footskip=14mm]{geometry}
\setlength\parindent{1.5em}

% Front matter pages follow each other without blank pages; chapters open on the right
\AddToHook{cmd/frontmatter/after}{\@openrightfalse\pagestyle{plain}}
\AddToHook{cmd/mainmatter/after}{\@openrighttrue\pagestyle{headings}}

% Pages left blank by \cleardoublepage carry no header or page number
\renewcommand\cleardoublepage{%
  \clearpage
  \if@twoside\ifodd\c@page\else\hbox{}\thispagestyle{empty}\newpage\fi\fi}

%%% HEADERS --------------------------------------------------------------------

\RequirePackage{fancyhdr}
% headings: page number outside, chapter (left page) and section (right page) inside;
% one-sided: chapter left, page number right
\fancypagestyle{headings}{%
  \fancyhf{}\renewcommand\headrulewidth{0pt}%
  \if@twoside
    \fancyhead[LE,RO]{\sffamily\small\thepage}%
    \fancyhead[RE]{\sffamily\small\color{cvutgray}\nouppercase{\leftmark}}%
    \fancyhead[LO]{\sffamily\small\color{cvutgray}\nouppercase{\rightmark}}%
  \else
    \fancyhead[R]{\sffamily\small\thepage}%
    \fancyhead[L]{\sffamily\small\color{cvutgray}\nouppercase{\leftmark}}%
  \fi}
% plain: chapter openings and front matter, page number centred at the bottom
\fancypagestyle{plain}{%
  \fancyhf{}\renewcommand\headrulewidth{0pt}%
  \fancyfoot[C]{\sffamily\small\thepage}}
\renewcommand\chaptermark[1]{%
  \markboth{\ifnum\c@secnumdepth>\m@ne\if@mainmatter\thechapter\quad\fi\fi#1}{}}
\renewcommand\sectionmark[1]{%
  \markright{\ifnum\c@secnumdepth>\z@\thesection\quad\fi#1}}

%%% HEADINGS -------------------------------------------------------------------

% Chapter: large blue number, bold title, short blue accent rule
\def\@makechapterhead#1{%
  \vspace*{8mm}%
  {\parindent\z@ \raggedright \sffamily
   \ifnum\c@secnumdepth>\m@ne\if@mainmatter
     {\color{cvutblue}\fontsize{54}{54}\selectfont\thechapter\par}\nobreak\vskip 5mm
   \fi\fi
   \cvut@chaptertitle{#1}}}
\def\@makeschapterhead#1{%
  \vspace*{8mm}%
  {\parindent\z@ \raggedright \sffamily \cvut@chaptertitle{#1}}}
\def\cvut@chaptertitle#1{%
  {\bfseries\fontsize{24}{30}\selectfont #1\par}\nobreak
  \vskip 4mm {\color{cvutblue}\rule{20mm}{2pt}\par}\nobreak
  \vskip 12mm}

% With \DocumentMetadata (PDF/A), current LaTeX typesets chapters through a heading
% template instead of \@makechapterhead, so the same look is set up there too.
\IfInstanceExistsT{heading}{chapter}{%
  \EditInstance{heading}{chapter}{
    prefix = \NoValue, after-vspace = 12mm,
    heading-decls = \raggedright\parindent\z@\sffamily,
    number-decls = \color{cvutblue}\fontsize{54}{54}\selectfont,
    title-decls = \normalcolor\bfseries\fontsize{24}{30}\selectfont}%
  \EditInstance{headformat}{chapter}{
    number-title-sep = 5mm,
    title-format = {#1\par\vskip 4mm{\color{cvutblue}\rule{20mm}{2pt}}}}}

\renewcommand\section{\@startsection{section}{1}{\z@}%
  {-3.5ex \@plus -1ex \@minus -.2ex}{1.5ex \@plus .2ex}{\sffamily\bfseries\Large\raggedright}}
\renewcommand\subsection{\@startsection{subsection}{2}{\z@}%
  {-3ex \@plus -1ex \@minus -.2ex}{1ex \@plus .2ex}{\sffamily\bfseries\large\raggedright}}
\renewcommand\subsubsection{\@startsection{subsubsection}{3}{\z@}%
  {-2.5ex \@plus -1ex \@minus -.2ex}{.8ex \@plus .2ex}{\sffamily\bfseries\normalsize\raggedright}}
\renewcommand\paragraph{\@startsection{paragraph}{4}{\z@}%
  {2ex \@plus 1ex \@minus .2ex}{-1em}{\sffamily\bfseries\normalsize}}
\def\@seccntformat#1{{\color{cvutblue}\csname the#1\endcsname}\quad}

% Unnumbered chapter that still appears in the contents and the header
\newcommand\cvut@unnumbered[1]{%
  \chapter*{#1}\phantomsection\addcontentsline{toc}{chapter}{#1}\markboth{#1}{#1}}

%%% FLOATS, TABLES, LISTS ------------------------------------------------------

% Caption labels in blue sans (works with and without \DocumentMetadata)
\def\fnum@figure{\textcolor{cvutblue}{\sffamily\bfseries\figurename~\thefigure}}
\def\fnum@table{\textcolor{cvutblue}{\sffamily\bfseries\tablename~\thetable}}
\AddToHook{cmd/@makecaption/before}{\small}
\g@addto@macro\@floatboxreset{\centering}
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{longtable}
\RequirePackage{pdfpages}

\renewcommand\labelitemi{\textcolor{cvutblue}{\textbullet}}
\renewcommand\labelitemii{\textcolor{cvutblue}{\textendash}}
\renewcommand\labelenumi{\textcolor{cvutblue}{\sffamily\bfseries\theenumi.}}
\renewcommand\labelenumii{\textcolor{cvutblue}{\sffamily\theenumii)}}

%%% THEOREMS -------------------------------------------------------------------

\newtheoremstyle{cvutplain}{\topsep}{\topsep}{\itshape}{}{\sffamily\bfseries\color{cvutblue}}{.}{.5em}{}
\newtheoremstyle{cvutdefinition}{\topsep}{\topsep}{\normalfont}{}{\sffamily\bfseries\color{cvutblue}}{.}{.5em}{}
\theoremstyle{cvutplain}
\newtheorem{theorem}{\cvutname{theorem}}[chapter]
\newtheorem{lemma}[theorem]{\cvutname{lemma}}
\newtheorem{corollary}[theorem]{\cvutname{corollary}}
\theoremstyle{cvutdefinition}
\newtheorem{definition}[theorem]{\cvutname{definition}}
\newtheorem{example}[theorem]{\cvutname{example}}
\newtheorem{remark}[theorem]{\cvutname{remark}}

%%% SOURCE CODE ----------------------------------------------------------------
% \begin{code}[language=Python] ... \end{code}, inline: \inlinecode|x = 1|
% LuaLaTeX uses piton (syntax highlighting, full Unicode). XeLaTeX uses fvextra:
% plain verbatim without highlighting, because listings scrambles letters such as ě, č, ř.

\ifLuaTeX
  \RequirePackage{piton}
  \PitonOptions{background-color=cvutlight, break-lines}
  \SetPitonStyle{Keyword = \color{cvutblue}\bfseries, Name.Function = \color{cvutblue},
    Name.Builtin = \color{cvutblue}, String = \color{cvutblue!60!black},
    String.Doc = \color{cvutgray}\itshape, Comment = \color{cvutgray}\itshape}
  \NewPitonEnvironment{code}{O{}}{\PitonOptions{#1}}{}
  \NewCommandCopy\inlinecode\piton
\else
  \RequirePackage{fvextra}
  \define@key{FV}{language}{} % accepted for compatibility with piton, ignored
  \DefineVerbatimEnvironment{code}{Verbatim}{bgcolor=cvutlight, breaklines, fontsize=\small}
  \NewCommandCopy\inlinecode\Verb
\fi

%%% INDEX ----------------------------------------------------------------------
% \index{term} in the text, \printindex at the end; latexmk runs upmendex.

\RequirePackage[noautomatic]{imakeidx}
\def\imki@finalmessage#1{} % latexmk reruns by itself, so drop the "remember to run" warning
\makeindex[intoc, columns=2]

%%% BIBLIOGRAPHY ---------------------------------------------------------------
% ČSN ISO 690, numeric citations, processed by biber

\RequirePackage{csquotes} % after fvextra, which warns otherwise
\RequirePackage[backend=biber, style=iso-numeric, sorting=none]{biblatex}
\defbibheading{bibliography}[\bibname]{\cvut@unnumbered{#1}}

%%% LINKS AND PDF METADATA -----------------------------------------------------

\RequirePackage{hyperref}
\hypersetup{colorlinks, linkcolor=., citecolor=cvutblue, urlcolor=cvutblue,
  pdflang=\cvut@langcode}
\AtBeginDocument{\hypersetup{pdftitle={\@title}, pdfauthor={\@author},
  pdfsubject={\cvut@typename}, pdfkeywords={\cvut@keywords}}}

% Greek letters in headings ($\Delta V$) as plain text in PDF bookmarks; without this,
% unicode-math + hyperref stop with "Improper alphabetic constant" (TeX Live 2026).
% Other math symbols in headings still need \texorpdfstring{$...$}{text}.
\pdfstringdefDisableCommands{%
  \def\alpha{α}\def\beta{β}\def\gamma{γ}\def\delta{δ}\def\epsilon{ϵ}%
  \def\varepsilon{ε}\def\zeta{ζ}\def\eta{η}\def\theta{θ}\def\vartheta{ϑ}%
  \def\iota{ι}\def\kappa{κ}\def\lambda{λ}\def\mu{μ}\def\nu{ν}\def\xi{ξ}%
  \def\pi{π}\def\varpi{ϖ}\def\rho{ρ}\def\varrho{ϱ}\def\sigma{σ}\def\varsigma{ς}%
  \def\tau{τ}\def\upsilon{υ}\def\phi{ϕ}\def\varphi{φ}\def\chi{χ}\def\psi{ψ}%
  \def\omega{ω}\def\Gamma{Γ}\def\Delta{Δ}\def\Theta{Θ}\def\Lambda{Λ}\def\Xi{Ξ}%
  \def\Pi{Π}\def\Sigma{Σ}\def\Upsilon{Υ}\def\Phi{Φ}\def\Psi{Ψ}\def\Omega{Ω}}
% hyperref drops the $ signs from bookmarks, which is what we want: don't warn about it
\let\cvut@catcodewarning\HyPsd@CatcodeWarning
\def\cvut@mathshift{math shift}
\def\HyPsd@CatcodeWarning#1{%
  \def\@tempa{#1}\ifx\@tempa\cvut@mathshift\else\cvut@catcodewarning{#1}\fi}

%%% ABBREVIATIONS --------------------------------------------------------------
% Either a plain list:  \begin{abbreviations} CPU & Central Processing Unit \\ \end{abbreviations}
% or smart acronyms:    \DeclareAcronym in front/acronyms.tex, \ac{...} in text, \printacronyms

\newenvironment{abbreviations}{%
  \cvut@unnumbered{\cvutname{abbreviations}}%
  \begin{longtable}{@{}>{\sffamily\bfseries\raggedright}p{.22\linewidth}%
                       >{\raggedright\arraybackslash}p{.74\linewidth}@{}}}%
  {\end{longtable}}

\RequirePackage{acro}
\NewAcroTemplate[heading]{cvut}{\cvut@unnumbered{\cvutname{abbreviations}}}
\acsetup{list/heading=cvut, list/template=tabular, make-links=true}

%%% FRONT MATTER ---------------------------------------------------------------

\newenvironment{acknowledgements}{\chapter*{\cvutname{acknowledgements}}}{}

\newenvironment{declaration}{\chapter*{\cvutname{declaration}}}{%
  \par\vspace{15mm}\noindent
  \cvutname{signedin} \cvut@fulldate\hfill
  \begin{tabular}[t]{@{}c@{}}\rule{50mm}{0.4pt}\\[1mm]\small\@author\end{tabular}\par}

% \begin{abstract} for the main language, \begin{abstract}[english] for another one
\NewDocumentEnvironment{abstract}{O{\cvut@main}}{%
  \begin{otherlanguage}{#1}%
  \chapter*{\cvutname{abstract}}%
}{%
  \par\bigskip\noindent
  {\sffamily\bfseries\cvutname{keywords}:}\ \cvut@pick\cvut@keywords\cvut@keywords@second\par
  \cvut@pick{}{\medskip\noindent{\sffamily\bfseries\cvutname{titletranslation}:}\ %
    \cvut@title@second\ifx\cvut@subtitle@second\@empty\else\ -- \cvut@subtitle@second\fi\par}%
  \end{otherlanguage}}

% Title page: every field in the main language, with the second language below it in grey.
% \cvut@insecond{text}: text set in the second language (its strings and hyphenation)
\newcommand\cvut@insecond[1]{{\color{cvutgray}\foreignlanguage{\cvut@second}{#1}}}
% \cvut@ifset\macro{code}: code only if \macro is not empty (fields given by the user)
\newcommand\cvut@ifset[1]{%
  \ifx#1\@empty\expandafter\@gobble\else\expandafter\@firstofone\fi}
% \cvut@ifdiffers{class text}{code}: code only if the text reads differently in the
% second language (Czech and Slovak share the faculty names, for example)
\newcommand\cvut@ifdiffers[1]{%
  \begingroup
    \protected@edef\@tempa{#1}\edef\languagename{\cvut@second}\protected@edef\@tempb{#1}%
  \expandafter\endgroup\ifx\@tempa\@tempb\expandafter\@gobble\else\expandafter\@firstofone\fi}
% \cvut@titlerow{label}{\main value}{\second value or \@empty}: two table rows
\newcommand\cvut@titlerow[3]{%
  \cvut@ifset#2{%
    \textcolor{cvutgray}{#1} & #2 \\
    \small\cvut@ifdiffers{#1}{\cvut@insecond{#1}} &
    \small\cvut@ifset#3{\cvut@insecond{#3}} \\[1.5mm]}}

\newcommand\cvut@titlepage{%
  \thispagestyle{empty}%
  \begingroup
  \raggedright\sffamily
  \begin{tabular}{@{}l@{\hspace{5mm}}l@{}}
    \raisebox{-.5\height}{\includegraphics[height=18mm]{ctu_logo_blue}} &
    \begin{tabular}{@{}l@{}}
      \textbf{\cvutname{university}}%
        \cvut@ifdiffers{\cvutname{university}}{\\\cvut@insecond{\cvutname{university}}}\\[1mm]
      \textcolor{cvutblue}{\cvut@facultyname}%
        \cvut@ifdiffers{\cvut@facultyname}{\\\cvut@insecond{\cvut@facultyname}}\\
      \cvut@department
        \cvut@ifset\cvut@department@second{\\\cvut@insecond{\cvut@department@second}}
    \end{tabular}
  \end{tabular}\par
  \vfill
  {\large\textcolor{cvutblue}{\cvut@typename}%
    \cvut@ifdiffers{\cvut@typename}{\enspace\cvut@insecond{/\enspace\cvut@typename}}\par}
  \vspace{5mm}
  {\bfseries\fontsize{28}{34}\selectfont\@title\par}
  \cvut@ifset\cvut@subtitle{\vspace{3mm}{\Large\cvut@subtitle\par}}
  \cvut@ifset\cvut@title@second{%
    \vspace{5mm}{\fontsize{18}{23}\selectfont\cvut@insecond{\cvut@title@second}\par}}
  \cvut@ifset\cvut@subtitle@second{\vspace{2mm}{\large\cvut@insecond{\cvut@subtitle@second}\par}}
  \vspace{12mm}
  {\Large\@author\par}
  \vfill\vfill
  {\color{cvutblue}\rule{\linewidth}{0.5pt}\par}
  \vspace{4mm}
  \begin{tabular}{@{}l@{\hspace{5mm}}l@{}}
    \cvut@titlerow{\cvut@supervisorname}\cvut@supervisor\@empty
    \cvut@titlerow{\cvutname{consultant}}\cvut@consultant\@empty
    \cvut@titlerow{\cvutname{programme}}\cvut@programme\cvut@programme@second
    \cvut@titlerow{\cvutname{specialisation}}\cvut@specialisation\cvut@specialisation@second
  \end{tabular}\par
  \vspace{4mm}
  \cvutname{city}, \cvutname{month\cvut@month}~\cvut@year
  \cvut@ifdiffers{\cvutname{city}, \cvutname{month\cvut@month}}%
    {\\\cvut@insecond{\cvutname{city}, \cvutname{month\cvut@month}~\cvut@year}}\par
  \endgroup
  \cleardoublepage}

% \maketitle: title page and (if \assignment is set) the official assignment PDF
\renewcommand\maketitle{%
  \frontmatter
  \cvut@titlepage
  \ifx\cvut@assignment\@empty\else
    \includepdf[pages=-]{\cvut@assignment}\cleardoublepage
  \fi}

\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

\endinput
