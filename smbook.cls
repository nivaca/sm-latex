% smbook: a class for annotated translations and their commentary
%
% Copyright (C) 2023-2026 Nicolas Vaughan <nicolasvaughan@proton.me>
% SPDX-License-Identifier: GPL-3.0-or-later

\NeedsTeXFormat{LaTeX2e}[2022-06-01]
\ProvidesClass{smbook}
        [2026/12/31 v1.1.0 smbook class]


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%      options     %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
% \smcolorfalse y \smcolortrue valen también dentro del documento.
\newif\ifsmcolor
\smcolortrue
\newif\ifsm@draft
\newcommand*{\sm@size}{12pt}
\newcommand*{\sm@sides}{twoside}
\newcommand*{\sm@bibfile}{BibTradSM.bib}
% The version in the footer; a \def before the class is respected.
\providecommand*{\SMVersion}{}

\DeclareKeys[smbook]{
  color    .if    = smcolor,
  draft    .if    = sm@draft,
  final    .ifnot = sm@draft,
  version  .store = \SMVersion,
  bibfile  .store = \sm@bibfile,
  10pt     .code  = \renewcommand*{\sm@size}{10pt},
  11pt     .code  = \renewcommand*{\sm@size}{11pt},
  12pt     .code  = \renewcommand*{\sm@size}{12pt},
  14pt     .code  = \renewcommand*{\sm@size}{14pt},
  oneside  .code  = \renewcommand*{\sm@sides}{oneside},
  twoside  .code  = \renewcommand*{\sm@sides}{twoside},
}
% lo demás (a4paper, openany...) es para memoir
\DeclareUnknownKeyHandler[smbook]{\PassOptionsToClass{\CurrentOption}{memoir}}
\ProcessKeyOptions[smbook]

\ifsm@draft
  \PassOptionsToClass{draft}{memoir}
\else
  \PassOptionsToClass{final}{memoir}
\fi
\PassOptionsToClass{\sm@size,\sm@sides}{memoir}
\LoadClass{memoir}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%% babel      %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\RequirePackage[english, german, french,
% greek,
greek.polytonic,
welsh, medievallatin,
spanish .minimal .nolists .nolayout .noshorthands .noquoting .uppernames .tabla
]{babel}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%% fonts      %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\RequirePackage{fontspec}
\defaultfontfeatures{Ligatures=TeX, Scale=MatchLowercase}
\setmainfont{LibertinusSerif}[ % sin espacios, o LuaLaTeX no la halla
  Ligatures = Common,
  Numbers = OldStyle,
  SmallCapsFeatures = {LetterSpace=5},
  % without this, MatchLowercase also scales the italics
  ItalicFeatures = {Scale=1},
]
\babelfont[greek]{rm}{LibertinusSerif}

% by file name: luaotfload does not find this font by its family name
\setmonofont[Scale=MatchLowercase,
Extension = .ttf,
UprightFont = *-Regular,
BoldFont = *-Bold,
ItalicFont = *-Italic,
BoldItalicFont = *-BoldItalic,
]{JetBrainsMonoNLNerdFontMono}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%    microtype     %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\RequirePackage[babel=true,
verbose=false,
tracking=true,
expansion=true,
protrusion=true,
final]{microtype}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%  load packages   %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\RequirePackage[autostyle=false,
  style=british,
  maxlevel=4]{csquotes}
\RequirePackage{latexcolors}
\RequirePackage{etoolbox}
\RequirePackage{graphicx}
\RequirePackage{relsize}
\RequirePackage{booktabs}
\RequirePackage{lua-widow-control}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%     settings     %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\clubpenalty=9996
\widowpenalty=9999
\brokenpenalty=4991
\predisplaypenalty=10000
\postdisplaypenalty=1549
\displaywidowpenalty=1602
\raggedbottom
\midsloppy
\parindent=14pt
\frenchspacing
\linespread{1.2}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%   chapterstyle   %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\makechapterstyle{smtrad}{%
  \chapterstyle{default}
  \setlength{\beforechapskip}{4em \@plus 1ex \@minus .2ex}
  \renewcommand*{\chapterheadstart}{\vspace*{\beforechapskip}}
  \renewcommand*{\printchaptername}{\centering}
  \renewcommand*{\chapternamenum}{}
  \renewcommand*{\printchapternum}{\centering}
  \renewcommand*{\afterchapternum}{}
  \renewcommand*{\printchaptertitle}[1]{\LARGE\itshape##1}
  \renewcommand*{\afterchaptertitle}{\vskip3\onelineskip}}

%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%% section style   %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\setsecheadstyle{\Large\itshape\centering}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%% pagestyle     %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\makepagestyle{smtrad}
\newcommand*{\@smtradmarks}{%
  \nouppercaseheads
  \createmark{chapter}{both}{nonumber}{}{}
  \createplainmark{toc}{both}{\contentsname}
  \createplainmark{lof}{both}{\listfigurename}
  \createplainmark{lot}{both}{\listtablename}
  \createplainmark{bib}{both}{\bibname}
  \createplainmark{index}{both}{\indexname}
  \createplainmark{glossary}{both}{\glossaryname}}
\makepsmarks{smtrad}{\@smtradmarks}
\makeevenhead{smtrad}{}{\leftmark}{}
\makeoddhead{smtrad}{}{\rightmark}{}

% % FOOTER ----------------------------------

% nada si el documento no dice su versión
\newcommand*{\SMVerCmd}{%
  \ifdefempty{\SMVersion}{}{{%
      \tiny%
      \ifsmcolor\color{darkred}\fi%
      v.~\SMVersion}}}
% la licencia, a la derecha del pie; se cambia redefiniendo \CCURL
\newcommand*{\CCURL}{{\tiny\href{https://www.gnu.org/licenses/gpl-3.0.html}{GPL-3.0-or-later}}}

\makeevenfoot{smtrad}{\SMVerCmd}{\thepage}{\CCURL}
\makeoddfoot{smtrad}{\SMVerCmd}{\thepage}{\CCURL}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%% custom part def. %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 

\renewcommand{\partnamefont}{\normalfont\huge}
\renewcommand{\partnumfont}{\normalfont\huge}
\renewcommand{\parttitlefont}{\normalfont\huge}
% only the title, in small capitals, on a page without header or footer
\renewcommand{\printpartname}{}
\renewcommand{\partnamenum}{}
\renewcommand{\printpartnum}{}
\renewcommand{\midpartskip}{}
\renewcommand{\printparttitle}[1]{\parttitlefont\textsc{\MakeTextUppercase{#1}}}
\aliaspagestyle{part}{empty}


% the style of the class, from the first page
\AtBeginDocument{%
  \chapterstyle{smtrad}%
  \pagestyle{smtrad}%
}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%        TOC       %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\renewcommand*{\cftpartfont}{\large\bfseries\scshape}
\renewcommand*{\cftpartpagefont}{\bfseries\scshape}
\renewcommand*{\cftchapterfont}{\bfseries\scshape}
\renewcommand*{\cftchapterpagefont}{\bfseries\scshape}
\renewcommand*{\cftsectionfont}{\normalfont}
\renewcommand*{\cftsectionpagefont}{\normalfont}
\renewcommand*{\cftpartaftersnumb}{\quad}
\setlength{\cftbeforechapterskip}{6pt}
\setlength{\cftbeforesectionskip}{0pt}
\cftsetindents{section}{1.5em}{2.2em}
\setrmarg{3.55em}
\setpnumwidth{2em}
\AtEndDocument{\addtocontents{toc}{\par}}
\AtEndDocument{\addtocontents{lof}{\par}}
\setsecnumdepth{chapter}
\maxsecnumdepth{chapter}
\settocdepth{chapter}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%% bibliography   %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\RequirePackage[authordate,
backend=biber,
citetracker=true,
hyperref=true,
parentracker=true,
backref=true,
indexing=cite,
]{biblatex-chicago}

\addbibresource{\sm@bibfile}


\DeclareCiteCommand{\citeabbr}
{\usebibmacro{prenote}}%
{\usebibmacro{citeindex}%
  \printtext[bibhyperref]{{\textcsc{\printfield{shorttitle}}}}}%
{\multicitedelim}%
{\usebibmacro{postnote}}

\DeclareCiteCommand*{\citeabbr}[\mkbibparens]
{\usebibmacro{prenote}}%
{\usebibmacro{citeindex}%
  \printtext[bibhyperref]{{\textcsc{\printfield{shorttitle}}}}}%
{\multicitedelim}%
{\usebibmacro{postnote}}

\newcommand*{\sv}{s.v.}
\newcommand*{\svv}{s.vv.}

\DeclareFieldFormat{shorttitle}{\textcsc{#1}}


\DefineBibliographyStrings{spanish}{%
  editor = {editor},
  editors = {editores},
  translator = {traductor},
  translators = {traductores},
  editortranslator = {editor y traductor},
  backrefpage= {Cit. en p.},
  backrefpages= {Cit. en pp.},
}
\urlstyle{tt}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%       debug      %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
% En borrador, la lengua de cada cita sale al margen.
\ifsm@draft
  \newcommand*{\ShL}{%
    \sidepar{{\ifsmcolor\color{ballblue}\fi\tiny\languagename}}}
\else
  \newcommand*{\ShL}{\relax}
\fi


%%%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%       macros       %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage{smmacros}
  

%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%       index      %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\makeindex
\makeindex[names]
\makeindex[titles]
\makeindex[lex] % lexemas
\makeindex[ms] % manuscritos
\makeindex[ed] % ediciones incunables latinas

\renewbibmacro*{citeindex}{\indexnames{labelname}{}}

\ifsmcolor
  \definecolor{Link}{HTML}{408080}
\else
  \definecolor{Link}{HTML}{000000}
\fi


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%     hyperref     %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%
\RequirePackage{hyperref}
\ifsmcolor
  \hypersetup{
    final=true,
    colorlinks=true,
    allcolors=Link,
  }
\else
  \hypersetup{
    final=true,
    linkbordercolor = {white},
    hidelinks,
  }
\fi


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%     footnote     %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%%
\renewcommand*{\thefootnote}{\fnsymbol{footnote}}
\RequirePackage[perpage]{zref}
\zmakeperpage{footnote}


%%%%%%%%%%%%%%%%%%%%%%%%%% 
%%%%       debug      %%%%
%%%%%%%%%%%%%%%%%%%%%%%%%% 
\ifsm@draft
  \RequirePackage[inline]{showlabels}
  \renewcommand{\showlabelfont}{\tiny\ifsmcolor\color{darkred}\fi}
\fi


  \endinput
  
  % ===============================================
  %%% Local Variables:
  %%% mode: latex
  %%% TeX-master: t
  %%% End:
