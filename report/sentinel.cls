% =============================================================================
%  sentinel.cls - document class of the Project Sentinel preliminary report
%  Hebrew (RTL) main language with English (LTR) terminology; LuaLaTeX only.
%
%  The ONLY design file of the report (PRD section 10-11). Chapters never set
%  fonts, colours, spacing or direction themselves: they use the commands below.
%  Every fix that repeats across the document is made HERE (iron rule, EX02 s.4),
%  with a version bump and a changelog line. See report/qa/README.md.
%
%  Binding layout (BOOK Table 11.1): Hebrew font David, 12 pt; 1.5 line spacing;
%  justified; margins 2.5 cm + 0.5 cm gutter (binding side = right, RTL book);
%  numbered equations, italic variables; SI units; figure caption BELOW,
%  table caption ABOVE, numbered by chapter.
%
%  CHANGELOG
%  0.1  2026-11-30  First version (milestone 9): layout, fonts, palette, BiDi
%                   commands, title page, banner/footer, boxes, tables, code box.
%  0.2  2026-11-30  Fix round Q1, board B005, fixer:
%                   F-006 \nis is defined after unicode-math, which redefined it
%                     as the math symbol U+22FC at \begin{document};
%                   F-007, F-008 pythonbox starts LTR with \noindent and sets its
%                     content in English: no reversed code, no 18 pt overfull;
%                   F-009 compound counters [section, subsection, figure, table,
%                     equation] are one LTR unit through \babelsublr;
%                   F-010 boxes are built LTR, content Hebrew: frame behind text;
%                     no-break flag of a preceding heading cleared first;
%                   F-011 \en never hyphenates [hyphen minima 62] and is robust;
%                     \emergencystretch 3em keeps justified lines within the measure;
%                   F-012 page styles are self-contained fancyhdr styles, so the
%                     front-matter style no longer clears the body banner/footer;
%                   F-013 page N of M only in the main matter;
%                   F-014, F-015 title band 2.4 cm, narrower than the 3.0 cm margin,
%                     English title lines set inline in the Hebrew block,
%                     band picture built LTR so its node text is drawn,
%                     and its vertical label is drawn inside the band;
%                   F-016 amber chapter numeral in a navy outlined square;
%                   F-019 five-segment watch strip in the banner;
%                   F-020 banner SENTINEL in small caps;
%                   F-022 status commands with a shape icon as second cue;
%                   F-023 every \includegraphics capped at 12.5 cm [PRD s.12].
%  0.3  2026-11-30  Fix round Q2, board B006, fixer:
%                   F-025 header and footer fields swapped: under the RTL body
%                     direction fancyhdr prints [L] on the right edge;
%                   F-026 geometry left/right swapped: under the RTL body direction
%                     geometry's left margin is the physical right one, so the
%                     3.0 cm binding margin is now on the right as intended;
%                   F-027 babel layout=lists: LTR lists [bibliography] inside the
%                     RTL body are indented on their own start side.
%  0.4  2026-11-30  Fix round Q3, board B006, fixer:
%                   F-030 first-level list label is a drawn navy dot, so no
%                     font has to contain U+2022 [David CLM does not];
%                   F-032 colour rule [director, prompt 39]: navy primary, teal only
%                     for system intelligence and monitoring, amber only for risks
%                     and warnings. Chapter numeral navy [supersedes F-016 on
%                     colour], heading rules navy, assumption box Slate, title
%                     label Slate, title rule navy, radar dot white, code strings
%                     Slate;
%                   F-034 watch strip fills from the right [RTL start] in proportion
%                     to \SentinelChapterTotal [default 8, PRD s.8], never repeats;
%                   F-031 stress cases added to tests/typography-test.tex; pythonbox may break
%                     across pages and code comments are upright Slate;
%                     status value and icon form one LTR unit.
%  0.5  2026-11-30  Milestone 10 carried item, board B007 task C1, fixer:
%                   F-038 wrapped code lines: every continuation is indented by a
%                     fixed 2em and starts with a Slate break arrow.
%  0.6  2026-12-01  Milestone 10 wave 1 fix round, board B007 task F1, fixer:
%                   F-039 the bibliography never prints the register metadata: a
%                     biber source map removes everything from 'verified:' or
%                     'TO-VERIFY:' on in the note field; reader labels before it stay;
%                   F-040 paragraph cells [p, m, b, X] inside table floats are set
%                     ragged at the end [flush to the RTL start], so narrow
%                     columns no longer stretch the word spacing.
%  0.7  2026-12-01  Milestone 11 carried item, board B008 task C1, fixer:
%                   F-058 DOIs and URLs in the bibliography are never letter-spaced:
%                     the stretch biblatex puts at URL break points [biburlbigskip
%                     0mu plus 3mu] is removed, and the entries are set ragged at
%                     the end, so a line before a URL break is no longer justified.
%  0.8  2026-12-01  Milestone 11 board B008 task P1, publisher [new feature]:
%                   literature matrix [BOOK s.5.1 Table 5.1; PRD s.8 ch3]: litmatrix
%                   environment, rows = papers, columns = themes; drawn coverage
%                   marks \litfull, \litpart, \litnone; \litgap cell [tint plus the
%                   word, never colour alone]; \litflagshiprow and \litownrow;
%                   \litlegend. Navy and Slate only; the own-project row is teal as
%                   the Sentinel series [F-032].
%  0.9  2026-12-01  Milestone 11 carried item, board B008 task C2, fixer:
%                   F-059 sentineldiagram ends its paragraph inside the group, so
%                     \centering is still in force when TeX breaks the line; TikZ
%                     figures were set flush left, 0.9 to 2.55 cm off centre.
%  0.10 2026-12-01  Milestone 11 fix round, board B008 task F1, fixer:
%                   F-060 babel writes no language switches to the toc, lof and
%                     lot files [select.write=omit]: an English block that spanned
%                     a page break left an open 'english' switch around the floats
%                     shipped inside it, and their list entries were set LTR;
%                   F-064 the note filter also removes the full stop before the
%                     metadata, so biblatex sets its own punctuation [no '.,'];
%                   F-065 chapter, section and subsection titles are ragged at the
%                     end, so a two-line title is no longer justified.
%  0.11 2026-12-01  Milestone 11, board B008 task F2, fixer:
%                   F-077 headings are kept with what follows: the heading colour is
%                     set in the label and title [horizontal mode], not in vertical
%                     mode, where its colour whatsit made the glue after a heading
%                     anchor a legal page break; the space check [needspace] runs
%                     before the heading command and not directly after another
%                     heading, so no break and no link anchor is left behind.
%  0.12 2026-12-01  Milestone 12, board B009 task F1, fixer:
%                   F-080 no line break at an explicit hyphen [\exhyphenpenalty
%                     10000]: an ID such as SEC-03 or a prefix letter with its
%                     unit [ב-\num{..}] was split over two lines and read out of
%                     order in RTL.
%  0.13 2026-12-01  Milestone 13, board B010 task F1, fixer:
%                   F-095 ragged paragraph cells [F-040] also in a tabular or
%                     tabularx outside a table float, e.g. the abbreviations
%                     list in a center block, which was justified with wide gaps.
%  0.14 2026-12-01  Milestone 14, board B011 task F1, fixer:
%                   F-109 the lists of figures and tables add their own TOC
%                     line [student review H18], like the summary and the
%                     abbreviations list.
% =============================================================================
\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{sentinel}[2026/12/01 v0.14 Project Sentinel report class]
\newcommand*\SentinelClassVersion{0.14}

\RequirePackage{iftex}
\ifluatex\else
  \ClassError{sentinel}{Compile with LuaLaTeX}{This class needs LuaLaTeX (EX02 s.3.1).}
\fi

\LoadClass[12pt,a4paper,oneside,openany]{book}

% --- Page geometry: BOOK Table 11.1 -------------------------------------------
% The body direction is RTL, and in it geometry's 'left' margin is the PHYSICAL
% RIGHT one [measured on the page]. So left=3.0cm puts the 2.5 cm margin plus the
% 0.5 cm gutter on the right, the binding side of an RTL book [F-026].
\RequirePackage[a4paper,top=2.5cm,bottom=2.5cm,left=3.0cm,right=2.5cm,
  headheight=26pt,headsep=14pt,footskip=30pt]{geometry}
\RequirePackage{setspace}
\onehalfspacing
% English terms are never hyphenated [F-011], so justified lines need some extra
% stretch before they overflow.
\setlength\emergencystretch{3em}

% --- Languages and BiDi (BOOK ch.14-15; Prompt B1) ------------------------------
% layout=lists: LTR lists inside the RTL body keep their indent on their own
% start side; without it the bibliography labels hung into the left margin [F-027].
\RequirePackage[english,bidi=basic,layout=counters.tabular.lists]{babel}
\babelprovide[main,import,onchar=ids fonts]{hebrew}
\babelprovide[import,onchar=ids fonts]{english}
% No language switches in the toc, lof and lot files [F-060]. Every English block
% wrote 'english' at its start and 'hebrew' at its end; when the block spanned a
% page break, floats shipped in between got an LTR list entry. The lists are
% Hebrew; English inside an entry is marked by \en, which writes nothing.
\babeladjust{select.write=omit}

% Fonts are loaded by FILE NAME, so the build does not depend on the font
% database (milestone 8 finding: luaotfload could not resolve "David CLM").
\babelfont[hebrew]{rm}[Extension=.otf,UprightFont=*-Medium,BoldFont=*-Bold,
  ItalicFont=*-MediumItalic,BoldItalicFont=*-BoldItalic]{DavidCLM}
\babelfont[hebrew]{sf}[Extension=.ttf,UprightFont=arial,BoldFont=arialbd,
  ItalicFont=ariali,BoldItalicFont=arialbi]{arial}
\babelfont[english]{rm}[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,
  ItalicFont=*-Italic,BoldItalicFont=*-BoldItalic,Numbers=Lining]{LibertinusSerif}
\babelfont[english]{sf}[Extension=.otf,UprightFont=*-Regular,BoldFont=*-Bold,
  ItalicFont=*-Italic]{LibertinusSans}
\babelfont{tt}[Extension=.ttf,UprightFont=*,BoldFont=*-Bold,Scale=0.85]{DejaVuSansMono}

\RequirePackage{amsmath}
\RequirePackage{unicode-math}
\setmathfont{LibertinusMath-Regular.otf}

% --- Palette (PRD s.11). One meaning per colour, everywhere -------------------
\RequirePackage[table]{xcolor}
\definecolor{SentinelNavy}{HTML}{12263A}   % structure: headings, banner, table heads
\definecolor{ClearTeal}{HTML}{1F7A6D}      % system intelligence and monitoring ONLY [incl. on-track status]
\definecolor{SignalAmber}{HTML}{D98E04}    % risks and warnings ONLY, never decorative [F-032]
\definecolor{BreachRed}{HTML}{B3261E}      % critical risk, R >= 12, failure
\definecolor{ForecastViolet}{HTML}{5B4B8A} % output of an AI model / forecast
\definecolor{Slate}{HTML}{5F6B76}          % secondary text, captions, footer
\definecolor{Paper}{HTML}{F6F4EE}          % box and zebra-row background
\definecolor{Rule}{HTML}{C9CED3}           % hairlines

% --- BiDi commands (the ONLY way chapters mark direction; Prompt B1 rules 1-5) -
% \en never hyphenates: a split English term inside Hebrew is read in the wrong
% order [F-011]. LuaTeX stores the hyphen minima in each glyph, so this is local.
% Robust, because \en is used in section titles [moving arguments].
\DeclareRobustCommand*\en[1]{\foreignlanguage{english}{%
  \lefthyphenmin=62 \righthyphenmin=62 #1}}             % English word or phrase
% No break at an explicit hyphen anywhere [F-080]: in this report a '-' joins an
% ID [SEC-03, REQ-09] or a prefix letter to its LTR unit [ב-\pct{50}], and a split
% reads out of order in RTL. The penalty is read when the paragraph is broken,
% so a local setting inside \en has no effect; it is set for the whole document.
\exhyphenpenalty=10000\relax
\newcommand*\texthebrew[1]{\foreignlanguage{hebrew}{#1}}% Hebrew inside English
\newcommand*\num[1]{\foreignlanguage{english}{#1}}      % number/date/version, one LTR unit
\newcommand*\pct[1]{\foreignlanguage{english}{#1\%}}    % percent
\newcommand*\range[2]{\foreignlanguage{english}{#1--#2}}% range, one LTR unit
% Amount in NIS; the shekel sign is set in the Hebrew font [Libertinus has no
% U+20AA]. unicode-math defines \nis as the math symbol U+22FC at \begin{document}
% and so replaced this command [F-006], so it is defined after that point.
\newcommand*\Sentinel@nis[1]{\num{#1}\,\texthebrew{\char8362\relax}}
\AddToHook{begindocument/end}{\let\nis\Sentinel@nis}
\newcommand*\usd[1]{\foreignlanguage{english}{\$#1}}    % amount in USD
\newcommand*\unit[2]{\foreignlanguage{english}{#1\,#2}} % SI value with unit
\newcommand*\heb[1]{\text{\texthebrew{#1}}}             % Hebrew inside a formula
\newenvironment{english}{\begin{otherlanguage}{english}}{\end{otherlanguage}}

% Compound counters are ONE left-to-right unit. babel's layout=counters keeps each
% number LTR but still orders the parts right to left, so 1.2 printed as 2.1 in
% headings, captions, references and lists [F-009].
\renewcommand\thesection{\babelsublr{\thechapter.\arabic{section}}}
\renewcommand\thesubsection{\babelsublr{\thechapter.\arabic{section}.\arabic{subsection}}}
\renewcommand\thefigure{\babelsublr{\thechapter.\arabic{figure}}}
\renewcommand\thetable{\babelsublr{\thechapter.\arabic{table}}}
\renewcommand\theequation{\babelsublr{\thechapter.\arabic{equation}}}

% --- Headings ------------------------------------------------------------------
\RequirePackage{titlesec}
\RequirePackage{needspace}
% Titles are ragged at the end [flush to the RTL start]: a justified two-line
% title stretched its first line to the full measure [F-065].
\titleformat{\chapter}[display]
  {\raggedright\sffamily\bfseries\color{SentinelNavy}}
  {\begingroup\setlength{\fboxsep}{6pt}\fcolorbox{SentinelNavy}{white}{% navy numeral [F-032, supersedes F-016 on colour]
     \fontsize{26}{26}\selectfont\color{SentinelNavy}\num{\thechapter}}\endgroup}
  {14pt}
  {\fontsize{24}{30}\selectfont}
  [{\color{SentinelNavy}\titlerule[1.2pt]}]% navy, not decorative teal [F-032]
\titlespacing*{\chapter}{0pt}{0pt}{28pt}
% Keep headings with what follows [F-077]. Two rules:
% [1] No colour command in the format argument: it runs in vertical mode, and its
%     colour whatsit sat between the heading anchor and the parskip glue, which made
%     that glue a legal page break after a heading. The colour goes in the label and
%     the title, which are set in horizontal mode.
% [2] The space check runs BEFORE the heading command, so a page break comes before
%     the link anchor, and it is skipped directly after another heading [\if@nobreak]:
%     needspace always inserts a -100 penalty, which would be a break point there.
\newcommand*\Sentinel@keepspace[1]{\par\if@nobreak\else\needspace{#1}\fi}
\AddToHook{cmd/section/before}{\Sentinel@keepspace{5\baselineskip}}
\AddToHook{cmd/subsection/before}{\Sentinel@keepspace{4\baselineskip}}
\titleformat{\section}
  {\raggedright\sffamily\bfseries\Large}
  {\color{SentinelNavy}\thesection}{0.8em}{\color{SentinelNavy}}
\titleformat{\subsection}
  {\raggedright\sffamily\bfseries\large}
  {\color{Slate}\thesubsection}{0.8em}{\color{Slate}}
\titleformat{\paragraph}[runin]{\bfseries\color{SentinelNavy}}{}{0pt}{}[.]
\setcounter{secnumdepth}{2}
\setcounter{tocdepth}{2}

% --- Running header and footer ------------------------------------------------
\RequirePackage{fancyhdr}
\RequirePackage{lastpage}
\newcommand*\SentinelDocId{SNT-PR-01}
% Banner: small-caps SENTINEL [F-020] and a five-segment watch strip [F-019]. The
% strip fills from the RIGHT [RTL start side] in proportion to the chapter position:
% ceil[chapter x 5 / \SentinelChapterTotal] navy segments, the rest hairline grey,
% so it never repeats and the last chapter fills it [F-034].
\newcommand*\SentinelChapterTotal{8}  % PRD s.8; \renewcommand it for another count
\newcommand*\SentinelShortTitle{\en{\addfontfeatures{Letters=SmallCaps}Sentinel}}
\newcommand*\SentinelCopyright{\en{\textcopyright\ 2026}}
\newcommand*\SentinelWatchStrip{\begin{tikzpicture}[baseline=0pt,x=1mm,y=1mm]
  \pgfmathtruncatemacro\Sentinel@seg{min(5,ceil(max(0,\value{chapter})*5/\SentinelChapterTotal))}%
  \foreach \i in {1,...,5}{%
    \ifnum\i>\Sentinel@seg\relax\def\Sentinel@c{Rule}\else\def\Sentinel@c{SentinelNavy}\fi
    \fill[\Sentinel@c] ({(5-\i)*4.2},0) rectangle ++(3.4,1.6);}
  \end{tikzpicture}}
\renewcommand{\chaptermark}[1]{\markboth{#1}{}}
% Footer: page N of M only in the main matter, where N and M are both arabic page
% numbers; the front matter shows its roman number alone [F-013].
\newcommand*\Sentinel@pagefoot{\small\color{Slate}%
  \if@mainmatter עמוד \num{\thepage} מתוך \num{\pageref*{LastPage}}\else\num{\thepage}\fi}
\newcommand*\Sentinel@idfoot{\footnotesize\color{Slate}%
  \num{\SentinelDocId\ · v\SentinelClassVersion}\quad\SentinelCopyright}
% Every page style is self-contained [\fancyhf{} plus all fields]. Before 0.2 the
% front-matter style cleared the shared fields and \pagestyle{fancy} inherited the
% empty header and the front-matter footer [F-012].
% Under the RTL body direction fancyhdr prints [L] on the physical RIGHT edge, so
% the start-side fields [chapter name, page N of M] are given as [L] [F-025].
\fancypagestyle{sentinelbody}{\fancyhf{}%
  \fancyhead[L]{\small\sffamily\color{SentinelNavy}\leftmark}%
  \fancyhead[R]{\small\sffamily\color{SentinelNavy}\babelsublr{\SentinelShortTitle\quad\SentinelWatchStrip}}%
  \renewcommand{\headrule}{{\color{SentinelNavy}\hrule height 0.6pt width\headwidth}}%
  \fancyfoot[L]{\Sentinel@pagefoot}\fancyfoot[R]{\Sentinel@idfoot}}
\fancypagestyle{plain}{\fancyhf{}\renewcommand{\headrule}{}%
  \fancyfoot[L]{\Sentinel@pagefoot}\fancyfoot[R]{\Sentinel@idfoot}}
\fancypagestyle{frontmatter}{\fancyhf{}\renewcommand{\headrule}{}%
  \fancyfoot[C]{\small\color{Slate}\num{\thepage}}}
\fancypagestyleassign{fancy}{sentinelbody}  % \pagestyle{fancy} = the body style
\pagestyle{fancy}

% --- Floats and captions (figure caption below, table caption above) ---------
\RequirePackage{graphicx}
\RequirePackage[font=small,labelfont={bf,color=SentinelNavy},labelsep=colon,
  justification=centering]{caption}
\captionsetup[table]{position=above,skip=6pt}
\captionsetup[figure]{position=below,skip=6pt}
\RequirePackage{float}
\graphicspath{{figures/out/}{figures/}}
% Figures are never wider than 12.5 cm [PRD s.12, F-023]: every \includegraphics
% gets max width as its LAST key, so a width request above the cap is reduced.
\RequirePackage[export]{adjustbox}
\newlength\SentinelFigureMaxWidth
\setlength\SentinelFigureMaxWidth{12.5cm}
\NewCommandCopy\Sentinel@includegraphics\includegraphics
\RenewDocumentCommand\includegraphics{s O{} m}{%
  \IfBooleanTF{#1}%
    {\Sentinel@includegraphics*[#2,max width=\SentinelFigureMaxWidth]{#3}}%
    {\Sentinel@includegraphics[#2,max width=\SentinelFigureMaxWidth]{#3}}}

% --- Tables: navy header, paper zebra rows, first column on the right ------
\RequirePackage{booktabs}
\RequirePackage{array}
\RequirePackage{tabularx}
\newcommand*\SentinelTableHead{\rowcolor{SentinelNavy}}
\newcommand*\colhead[1]{\textcolor{white}{\bfseries\sffamily #1}}
\newcommand*\SentinelZebra{\rowcolors{2}{Paper}{white}}
% Paragraph cells in tables are ragged at the end [F-040]: justified narrow cells
% stretched the word spacing. Under the RTL body \raggedright is flush to the
% start [right] side, measured on the page. Local to table floats; \arraybackslash
% keeps \\ as the row end.
% F-095 [v0.13]: the same rule for tabular and tabularx outside a float; applied
% once per group, so a tabular inside a table float does not wrap it twice.
\newcommand*\Sentinel@raggedcells{%
  \ifdefined\Sentinel@arrayparboxrestore\else
    \let\Sentinel@arrayparboxrestore\@arrayparboxrestore
    \def\@arrayparboxrestore{\Sentinel@arrayparboxrestore\raggedright\arraybackslash}%
  \fi}
\AddToHook{env/table/begin}{\Sentinel@raggedcells}
\AddToHook{env/tabular/begin}{\Sentinel@raggedcells}
\AddToHook{env/tabularx/begin}{\Sentinel@raggedcells}

% --- Literature matrix [BOOK s.5.1 Table 5.1; CLS 0.8] --------------------------
% Rows are papers, columns are themes; the empty cells show the gap. Usage, inside a
% table float [caption above]:
%   \begin{litmatrix}{4}            % number of theme columns
%   \SentinelTableHead \colhead{מקור} & \colhead{נושא א} & ... \\
%   S-01 \cite{..} & \litfull & \litpart & \litnone & \litnone \\
%   \litflagshiprow \textbf{S-09} & ... \\
%   \midrule \litownrow \en{Sentinel} & \litfull & ... & \litgap \\
%   \end{litmatrix}
%   \litlegend
% Marks are drawn with TikZ [no font glyph, F-030] and each is one LTR unit [F-036].
% Shape, not colour, carries the meaning: full disc, half disc, short dash.
\newlength\SentinelLitSourceWidth \setlength\SentinelLitSourceWidth{3.8cm}
\newlength\SentinelLitThemeWidth  \setlength\SentinelLitThemeWidth{1.9cm}
\newcommand*\Sentinel@litmark[1]{\babelsublr{\tikz[baseline=-0.6ex,x=1ex,y=1ex]{#1}}}
\newcommand*\litfull{\Sentinel@litmark{\fill[SentinelNavy] (0,0) circle (0.75);}}
\newcommand*\litpart{\Sentinel@litmark{\draw[SentinelNavy,line width=0.5pt] (0,0) circle (0.75);
  \fill[SentinelNavy] (0,0.75) arc (90:270:0.75) -- cycle;}}
\newcommand*\litnone{\Sentinel@litmark{\draw[Slate,line width=0.8pt] (-0.6,0) -- (0.6,0);}}
% The gap cell: a navy tint plus the word, so it never relies on colour alone [F-022].
\newcommand*\litgap{\cellcolor{SentinelNavy!14}{\sffamily\bfseries\footnotesize\color{SentinelNavy}פער}}
% The flagship paper: Paper tint is the zebra colour, so a navy tint marks the row.
\newcommand*\litflagshiprow{\rowcolor{SentinelNavy!8}}
% The own project row [Sentinel]: the teal of the Sentinel series [F-032], very light,
% separated from the literature rows by a rule [put \midrule before it].
\newcommand*\litownrow{\rowcolor{ClearTeal!10}}
\newenvironment{litmatrix}[1]{%
  \centering\small\SentinelZebra
  \begin{tabular}{>{\raggedright\arraybackslash}p{\SentinelLitSourceWidth}
    *{#1}{>{\centering\arraybackslash}m{\SentinelLitThemeWidth}}}}%
  {\end{tabular}\par}
\newcommand*\litlegend{\par\smallskip{\centering\footnotesize\color{Slate}%
  \litfull\ נבחן במלואו\qquad\litpart\ נבחן חלקית\qquad\litnone\ לא נבחן\qquad
  \colorbox{SentinelNavy!14}{\sffamily\bfseries\color{SentinelNavy}פער}\ פער הידע\par}}

% --- Status marks: colour PLUS a shape icon, never colour alone [PRD s.11, F-022]
% critical = red triangle, warning = amber diamond, on track = teal circle.
% Value and icon are ONE LTR unit [value, then icon]: inside running RTL text the
% loose icon attached itself to the preceding word [stress case F-031, Q3].
\newcommand*\Sentinel@status[3]{\babelsublr{\textcolor{#1}{%
  \textbf{#3}\,\tikz[baseline=0pt,x=1mm,y=1mm]\fill[#1] #2;}}}
\newcommand*\statuscritical[1]{\Sentinel@status{BreachRed}{(0,0)--(2,0)--(1,1.8)--cycle}{#1}}
\newcommand*\statuswarning[1]{\Sentinel@status{SignalAmber}{(1,0)--(2,1)--(1,2)--(0,1)--cycle}{#1}}
\newcommand*\statusontrack[1]{\Sentinel@status{ClearTeal}{(1,0.9) circle (0.9)}{#1}}

% --- Boxes (frame LTR, content RTL; never split) ------------------------------
% The box is started in an LTR paragraph without indent, and its content [title
% included] is Hebrew. Started inside RTL, tcolorbox drew the frame in the right
% margin, away from the text [F-010].
\RequirePackage[most]{tcolorbox}
\newcommand*\Sentinel@box[3]{%
  \newtcolorbox{#1}[1][]{enhanced,breakable=false,colback=Paper,colframe=#2,
    boxrule=0pt,leftrule=0pt,rightrule=3pt,arc=0pt,outer arc=0pt,
    left=8pt,right=10pt,top=6pt,bottom=6pt,
    fonttitle=\sffamily\bfseries\small,coltitle=#2,colbacktitle=Paper,
    before={\par\smallskip\otherlanguage{english}\noindent},after={\par\smallskip},
    before upper pre={\otherlanguage{hebrew}},
    title={#3##1},attach title to upper={\par\smallskip}}%
  \Sentinel@afterheadingfix{#1}}
% Directly after a heading the no-break flag of \@afterheading is still set, and
% tcolorbox then placed the frame mirrored into the margin [F-010, first box after
% a heading]. The flag is cleared before the box group; \nobreak keeps the heading
% with the box.
\newcommand*\Sentinel@afterheadingfix[1]{%
  \AddToHook{env/#1/before}{\if@nobreak\par\nobreak\@nobreakfalse\everypar{}\fi}}
\Sentinel@box{sentinelinsight}{ClearTeal}{תובנה}
\Sentinel@box{riskalert}{BreachRed}{התרעת סיכון}
\Sentinel@box{assumption}{Slate}{הנחה}% neutral: an assumption is not a risk [F-032]
\Sentinel@box{aiforecast}{ForecastViolet}{תחזית מודל}
\Sentinel@box{definition}{SentinelNavy}{הגדרה}

% --- Code box (pythonbox; LTR, wraps long lines; qa-code) ------------------
\RequirePackage{listings}
\lstdefinestyle{sentinel}{basicstyle=\ttfamily\small,columns=fullflexible,
  keepspaces=true,breaklines=true,breakatwhitespace=false,showstringspaces=false,
  % Every continuation: fixed 2em indent plus a break arrow, so it never reads as a
  % new statement [F-038]. The indent is part of postbreak: listings' breakindent
  % [a hanging indent] was lost on some wraps inside the RTL document.
  breakindent=0pt,breakautoindent=false,
  postbreak=\mbox{\hspace*{2em}\textcolor{Slate}{$\hookrightarrow$}\space},
  keywordstyle=\color{SentinelNavy}\bfseries,commentstyle=\color{Slate},% DejaVu Sans Mono has no italic [F-031]
  stringstyle=\color{Slate},numbers=none,frame=none}% no teal syntax colouring [F-032]
\newtcblisting{pythonbox}[1][]{listing only,listing engine=listings,
  listing options={style=sentinel,language=Python},colback=Paper,colframe=Rule,
  boxrule=0.4pt,arc=0pt,left=6pt,right=6pt,top=2pt,bottom=2pt,breakable,% code may split [F-031 item 3]
  % LTR paragraph without indent [the 18 pt overfull, F-007] and English content,
  % so code is not reordered right to left [F-008].
  before={\par\smallskip\otherlanguage{english}\noindent},after={\par\smallskip},
  before upper={\otherlanguage{english}},#1}
\Sentinel@afterheadingfix{pythonbox}

% --- Diagrams (always inside an English environment; Prompt B1 rule 6) ------
\RequirePackage{tikz}
\usetikzlibrary{positioning,arrows.meta,calc,fit,shapes.geometric}
% TeX applies \leftskip and \rightskip when the paragraph ends. Without the \par
% before \end{english} the paragraph ended after the group, \centering was already
% undone, and every diagram was set flush left [F-059].
\newenvironment{sentineldiagram}{\begin{english}\centering}{\par\end{english}}

% --- Bibliography: IEEE through biber (EX02 Table 1, BOOK s.17) ------------
\RequirePackage[backend=biber,style=ieee,sorting=none]{biblatex}
% The note field carries the source-register metadata [verified: date, who, S-xx,
% read: ...]. It is QA data, not part of an IEEE reference, so biber removes it at
% print time; a reader label written before it [Preprint, not peer-reviewed.] stays,
% and a note left empty is dropped [F-039]. The full stop before the metadata goes
% with it: biblatex does not see a full stop left at the end of the field and adds
% its own comma ['documentation., Accessed'], so it sets the punctuation [F-064].
\DeclareSourcemap{\maps[datatype=bibtex]{%
  \map{\step[fieldsource=note, match=\regexp{[.]?\s*(verified|TO-VERIFY):.*}, replace={}]}%
  \map{\step[fieldsource=note, match=\regexp{\A\s*\Z}, final]\step[fieldset=note, null]}}}
% DOIs and URLs: biblatex lets justification stretch the space at URL break points
% [. / :], which letter-spaced a DOI at a line end. No stretch there, and the
% entries are ragged at the end [flush left inside the LTR block] [F-058].
\biburlbigskip=0mu\relax
\appto\bibsetup{\raggedright}
\newcommand*\SentinelBibliography{%
  \chapter*{מקורות}\addcontentsline{toc}{chapter}{מקורות}\markboth{מקורות}{}%
  \begin{english}\printbibliography[heading=none]\end{english}}

% --- Lists, links ------------------------------------------------------------
\RequirePackage{enumitem}
% First-level bullet drawn as a navy dot: David CLM has no U+2022, so the default
% \textbullet printed a missing glyph in every Hebrew list [F-030].
\renewcommand*\labelitemi{\tikz[baseline=-0.6ex]\fill[SentinelNavy] (0,0) circle (0.55ex);}
\setlist{itemsep=2pt,topsep=4pt}
\RequirePackage[hidelinks]{hyperref}
% PDF bookmarks: the BiDi wrappers reduce to their text.
\pdfstringdefDisableCommands{\def\en#1{#1}\def\num#1{#1}\def\babelsublr#1{#1}}
% The lists of figures and tables get a TOC line like the other unnumbered front
% parts [F-109, v0.14]; the entry is written after the list heading, so it shows
% the list's first page.
\AtBeginDocument{%
  \patchcmd\listoffigures{\@starttoc{lof}}%
    {\phantomsection\addcontentsline{toc}{chapter}{\listfigurename}\@starttoc{lof}}%
    {}{\ClassWarning{sentinel}{F-109: list of figures TOC entry not patched}}%
  \patchcmd\listoftables{\@starttoc{lot}}%
    {\phantomsection\addcontentsline{toc}{chapter}{\listtablename}\@starttoc{lot}}%
    {}{\ClassWarning{sentinel}{F-109: list of tables TOC entry not patched}}}

% --- Title page --------------------------------------------------------------
\newcommand*\SentinelTitleHe{}\newcommand*\SentinelSubtitleHe{}
\newcommand*\SentinelTitleEn{}\newcommand*\SentinelAuthorsHe{}
\newcommand*\SentinelAuthorsEn{}\newcommand*\SentinelAffiliation{}
\newcommand*\SentinelDate{}
\newcommand*\SentinelSetup[1]{\setkeys{sentinel}{#1}}
\RequirePackage{keyval}
\define@key{sentinel}{title}{\renewcommand*\SentinelTitleHe{#1}}
\define@key{sentinel}{subtitle}{\renewcommand*\SentinelSubtitleHe{#1}}
\define@key{sentinel}{title-en}{\renewcommand*\SentinelTitleEn{#1}}
\define@key{sentinel}{authors}{\renewcommand*\SentinelAuthorsHe{#1}}
\define@key{sentinel}{authors-en}{\renewcommand*\SentinelAuthorsEn{#1}}
\define@key{sentinel}{affiliation}{\renewcommand*\SentinelAffiliation{#1}}
\define@key{sentinel}{date}{\renewcommand*\SentinelDate{#1}}

\newcommand*\SentinelTitlePage{%
  \begin{titlepage}
  % The overlay is built LTR: inside RTL, TikZ lost the node text [F-015].
  \babelsublr{\begin{tikzpicture}[remember picture,overlay]
    % vertical navy band on the start (right) edge with the radar-arc motif.
    % 2.4 cm < the 3.0 cm right margin, so no text runs under it [F-014].
    \fill[SentinelNavy] (current page.north east) rectangle ++(-2.4cm,-\paperheight);
    \begin{scope}[shift={($(current page.north east)+(-1.2cm,-5cm)$)}]
      \foreach \r in {0.4,0.7,1.0}{\draw[ClearTeal,line width=1.2pt] (0,0) circle (\r);}
      \draw[ClearTeal!60,line width=0.6pt] (0,0) -- (60:1.1);
      \fill[white] (60:0.85) circle (2.2pt);% no decorative amber [F-032]
      \fill[white] (0,0) circle (1.6pt);
    \end{scope}
    % vertical label centred in the band [F-015]
    \node[rotate=90,anchor=center,text=white,font=\sffamily\bfseries\large]
      at ($(current page.south east)+(-1.2cm,7cm)$) {\en{PROJECT SENTINEL}};
  \end{tikzpicture}}%
  \thispagestyle{empty}
  \vspace*{3.2cm}
  {\sffamily\color{Slate}\large דוח מכין\par}
  \vspace{0.6cm}
  {\sffamily\bfseries\color{SentinelNavy}\fontsize{26}{34}\selectfont\SentinelTitleHe\par}
  \vspace{0.5cm}
  {\large\color{Slate}\SentinelSubtitleHe\par}
  \vspace{0.8cm}
  {\sffamily\color{SentinelNavy}\large\en{\SentinelTitleEn}\par}% inline, not an LTR paragraph [F-014]
  \vfill
  {\color{SentinelNavy}\rule{0.55\textwidth}{1.2pt}\par}
  \vspace{0.4cm}
  {\large\SentinelAuthorsHe\par}
  {\en{\SentinelAuthorsEn}\par}
  \vspace{0.3cm}
  {\color{Slate}\SentinelAffiliation\par}
  {\color{Slate}\SentinelDate\par}
  \vspace{0.6cm}
  {\footnotesize\color{Slate}\SentinelCopyright\ · כל הזכויות שמורות למחברים\par}
  \end{titlepage}}

\AtBeginDocument{\pagestyle{fancy}}
\endinput
