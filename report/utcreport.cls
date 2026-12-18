\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{utcreport}[2026/12/08 Paper-like UTC academic report class]

% -----------------------------------------------------------------------------
% Class options
% -----------------------------------------------------------------------------
\newif\ifUTCfrench\UTCfrenchtrue
\newif\ifUTCcompact\UTCcompactfalse
\newif\ifUTCmonochrome\UTCmonochromefalse
\newif\ifUTClinkboxes\UTClinkboxesfalse
\def\UTC@ptsize{11pt}

\DeclareOption{french}{\UTCfrenchtrue}
\DeclareOption{english}{\UTCfrenchfalse}
\DeclareOption{compact}{\UTCcompacttrue}
\DeclareOption{monochrome}{\UTCmonochrometrue}
\DeclareOption{linkboxes}{\UTClinkboxestrue}
\DeclareOption{10pt}{\def\UTC@ptsize{10pt}}
\DeclareOption{11pt}{\def\UTC@ptsize{11pt}}
\DeclareOption{12pt}{\def\UTC@ptsize{12pt}}
\DeclareOption*{\PassOptionsToClass{\CurrentOption}{article}}
\ProcessOptions\relax

\LoadClass[a4paper,\UTC@ptsize]{article}

% -----------------------------------------------------------------------------
% Encoding, language and unified mathematical font (Latin Modern everywhere)
% -----------------------------------------------------------------------------
\RequirePackage[T1]{fontenc}
\RequirePackage[utf8]{inputenc}
\ifUTCfrench
  \RequirePackage[french]{babel}
  \frenchbsetup{StandardLists=true}
\else
  \RequirePackage[english]{babel}
\fi
\RequirePackage{lmodern}
\RequirePackage{textcomp}
\RequirePackage{microtype}
\RequirePackage{csquotes}

% -----------------------------------------------------------------------------
% Official UTC palette (from Graphismes-UTC/couleurs/couleurs_UTC.sty)
% -----------------------------------------------------------------------------
\RequirePackage{xcolor}
\definecolor{jauneUTC}{RGB}{255,217,17}
\definecolor{jauneClairUTC}{RGB}{255,245,204}
\definecolor{grisUTC}{RGB}{89,89,89}
\definecolor{grisClairUTC}{RGB}{208,208,208}
\definecolor{vertRechercheUTC}{RGB}{151,191,13}
\definecolor{orangePedagogieUTC}{RGB}{236,117,46}
\definecolor{bleuFormationUTC}{RGB}{0,158,224}

\colorlet{UTCjaune}{jauneUTC}
\colorlet{UTCgris}{grisUTC}
\colorlet{UTCgrisclair}{grisClairUTC}
\colorlet{UTCfilet}{grisClairUTC!80!white}
\colorlet{UTCbleu}{bleuFormationUTC!72!black}

\ifUTCmonochrome
  \colorlet{UTCjaune}{black}
  \colorlet{jauneUTC}{black}
  \colorlet{UTCgris}{black}
  \colorlet{grisUTC}{black}
  \colorlet{UTCbleu}{black}
\fi

% -----------------------------------------------------------------------------
% Geometry and core packages
% -----------------------------------------------------------------------------
\RequirePackage[
  a4paper,
  margin=2.5cm,
  headheight=15pt,
  headsep=7mm,
  footskip=12mm
]{geometry}

\RequirePackage{graphicx}
\RequirePackage{float}
\RequirePackage{subcaption}
\RequirePackage{amsmath,amssymb,mathtools,amsthm}
\RequirePackage{booktabs,tabularx,array,multirow}
\RequirePackage{siunitx}
\RequirePackage[linesnumbered,ruled,vlined]{algorithm2e}
\RequirePackage{enumitem}
\RequirePackage{titlesec,needspace,placeins}
\RequirePackage{fancyhdr}
\RequirePackage{listings}
\RequirePackage{tikz,pgfplots}
\RequirePackage{keyval}
\RequirePackage{etoolbox}

\PassOptionsToPackage{hyphens}{url}
\ifUTClinkboxes
  \RequirePackage[colorlinks=false,pdfborder={0 0 1.2},
    linkbordercolor=UTCjaune,citebordercolor=UTCjaune,urlbordercolor=UTCjaune]{hyperref}
\else
  \RequirePackage[hidelinks]{hyperref}
\fi

\urlstyle{same}
\hypersetup{bookmarksnumbered=true,pdfdisplaydoctitle=true}

% -----------------------------------------------------------------------------
% TikZ and pgfplots (strictly same serif mathematical font)
% -----------------------------------------------------------------------------
\usetikzlibrary{arrows.meta,positioning,calc}
\pgfplotsset{
  compat=1.18,
  utcplot/.style={
    width=.84\linewidth,
    height=5.6cm,
    grid=major,
    grid style={draw=UTCfilet,line width=.35pt},
    axis line style={draw=UTCgris,line width=.5pt},
    tick style={draw=UTCgris},
    tick label style={font=\normalfont\footnotesize,color=UTCgris},
    label style={font=\normalfont\small,color=black},
    legend style={
      font=\normalfont\footnotesize,
      draw=UTCfilet,
      fill=white,
      cells={anchor=west},
      inner sep=3.5pt
    },
    cycle list={
      {black,thick,mark=*,mark size=1.8pt},
      {UTCbleu,thick,dashed,mark=square*,mark size=1.8pt},
      {UTCgris,thick,dotted,mark=triangle*,mark size=2pt}
    }
  }
}

% -----------------------------------------------------------------------------
% Paper-like spacing, floats, captions and 3-level lists
% -----------------------------------------------------------------------------
\linespread{1.08}
\renewcommand{\arraystretch}{1.12}
\setlength{\parindent}{0pt}
\setlength{\parskip}{.42em plus .08em minus .04em}
\raggedbottom

\widowpenalty=10000
\clubpenalty=10000
\displaywidowpenalty=10000

\setlength{\textfloatsep}{14pt plus 3pt minus 2pt}
\setlength{\floatsep}{12pt plus 3pt minus 2pt}
\renewcommand{\topfraction}{.9}
\renewcommand{\textfraction}{.08}
\renewcommand{\floatpagefraction}{.85}

\captionsetup{
  font=small,
  labelfont=sc,
  margin=4mm
}

\setlist{itemsep=0.18em,topsep=0.35em,leftmargin=1.6em}
\setlist[itemize,1]{label=\textcolor{UTCjaune}{\textbullet}}
\setlist[itemize,2]{label=\textcolor{UTCgris}{\textbullet}}
\setlist[itemize,3]{label=\textcolor{UTCgris}{$\ast$}}

\sisetup{detect-all,group-minimum-digits=4}
\ifUTCfrench
  \sisetup{output-decimal-marker={,}}
\fi

% -----------------------------------------------------------------------------
% Paper-like UTC heading hierarchy (single serif font, crisp yellow accent)
% -----------------------------------------------------------------------------
\titleformat{\section}
  {\normalfont\large\bfseries\color{black}}
  {\thesection}{0.7em}{}
  [\vspace{2pt}{\color{UTCjaune}\hrule height 0.65pt}]

\titleformat{\subsection}
  {\normalfont\normalsize\bfseries\color{UTCgris}}
  {\thesubsection}{0.65em}{}

\titleformat{\subsubsection}
  {\normalfont\normalsize\itshape\color{UTCgris}}
  {\thesubsubsection}{0.65em}{}

\titleformat{\paragraph}[block]
  {\normalfont\normalsize\bfseries}
  {}{0pt}{}

\titlespacing*{\section}{0pt}{2.4ex plus .5ex minus .2ex}{1.1ex}
\titlespacing*{\subsection}{0pt}{2.0ex plus .4ex minus .2ex}{.75ex}
\titlespacing*{\subsubsection}{0pt}{1.6ex plus .3ex minus .2ex}{.55ex}
\titlespacing*{\paragraph}{0pt}{1.5ex plus .35ex minus .15ex}{.3ex}

\AddToHook{cmd/section/before}{\Needspace{6\baselineskip}}
\AddToHook{cmd/subsection/before}{\Needspace{4\baselineskip}}
\AddToHook{cmd/subsubsection/before}{\Needspace{3\baselineskip}}

% -----------------------------------------------------------------------------
% Localized labels, math environments and algorithm2e
% -----------------------------------------------------------------------------
\ifUTCfrench
  \addto\captionsfrench{%
    \renewcommand{\contentsname}{Sommaire}%
    \renewcommand{\tablename}{Tableau}%
  }
  \newcommand{\UTClabelSupervised}{Encadré par}
  \newcommand{\UTClabelGroup}{Groupe}
  \newcommand{\UTClabelListing}{Programme}
  \newcommand{\UTClabelAbstract}{Résumé}
  \SetAlgorithmName{Algorithme}{algorithme}{Liste des algorithmes}
  \SetKwInput{KwIn}{Entrée}
  \SetKwInput{KwOut}{Sortie}
  \newtheorem{theorem}{Théorème}[section]
  \newtheorem{proposition}[theorem]{Proposition}
  \newtheorem{lemma}[theorem]{Lemme}
  \newtheorem{corollary}[theorem]{Corollaire}
  \theoremstyle{definition}
  \newtheorem{definition}[theorem]{Définition}
  \newtheorem{example}[theorem]{Exemple}
  \theoremstyle{remark}
  \newtheorem{remark}[theorem]{Remarque}
\else
  \newcommand{\UTClabelSupervised}{Supervised by}
  \newcommand{\UTClabelGroup}{Group}
  \newcommand{\UTClabelListing}{Listing}
  \newcommand{\UTClabelAbstract}{Abstract}
  \SetKwInput{KwIn}{Input}
  \SetKwInput{KwOut}{Output}
  \newtheorem{theorem}{Theorem}[section]
  \newtheorem{proposition}[theorem]{Proposition}
  \newtheorem{lemma}[theorem]{Lemma}
  \newtheorem{corollary}[theorem]{Corollary}
  \theoremstyle{definition}
  \newtheorem{definition}[theorem]{Definition}
  \newtheorem{example}[theorem]{Example}
  \theoremstyle{remark}
  \newtheorem{remark}[theorem]{Remark}
\fi

\newcommand{\R}{\mathbb{R}}
\newcommand{\N}{\mathbb{N}}
\newcommand{\Z}{\mathbb{Z}}
\newcommand{\C}{\mathbb{C}}
\newcommand{\dd}{\,\mathrm{d}}

% -----------------------------------------------------------------------------
% Minimal paper-like abstract, note and optional end mark
% -----------------------------------------------------------------------------
\newenvironment{utcabstract}{%
  \begin{quote}\small
    \noindent\textbf{\UTClabelAbstract.}\quad\ignorespaces
}{\end{quote}\vspace{0.5em}}

\newenvironment{utcnote}[1][]{%
  \par\vspace{0.5em}
  \noindent\hspace{0.2em}%
  \begin{tabular}{|@{\hspace{0.9em}}p{\dimexpr\linewidth-1.4em\relax}@{}}
    \ifstrempty{#1}{}{\textbf{#1.}\quad}\ignorespaces
}{%
  \end{tabular}\par\vspace{0.5em}
}

\newcommand{\UTCendmark}{\par\vspace{1em}\[ \star \quad \star \quad \star \]}

% -----------------------------------------------------------------------------
% Clean code listings (Latin Modern Mono, UTF-8 accents, no --shell-escape)
% -----------------------------------------------------------------------------
\renewcommand{\lstlistingname}{\UTClabelListing}
\lstdefinestyle{utc}{
  basicstyle=\ttfamily\small,
  keywordstyle=\bfseries,
  commentstyle=\itshape\color{UTCgris},
  stringstyle=\color{UTCgris},
  numbers=left,
  numberstyle=\scriptsize\color{UTCgris},
  numbersep=9pt,
  frame=tb,
  rulecolor=\color{UTCfilet},
  framerule=.45pt,
  xleftmargin=1.6em,
  framexleftmargin=1.6em,
  breaklines=true,
  showstringspaces=false,
  columns=fullflexible,
  keepspaces=true,
  tabsize=4,
  captionpos=b,
  aboveskip=0.9em,
  belowskip=0.7em,
  literate=
    {é}{{\'e}}1 {è}{{\`e}}1 {ê}{{\^e}}1 {ë}{{\"e}}1
    {à}{{\`a}}1 {â}{{\^a}}1 {ç}{{\c{c}}}1
    {î}{{\^i}}1 {ï}{{\"i}}1 {ô}{{\^o}}1
    {ù}{{\`u}}1 {û}{{\^u}}1 {ü}{{\"u}}1
    {É}{{\'E}}1 {È}{{\`E}}1 {Ê}{{\^E}}1 {À}{{\`A}}1 {Ç}{{\c{C}}}1
}
\lstset{style=utc}

% -----------------------------------------------------------------------------
% Metadata keys
% -----------------------------------------------------------------------------
\define@key{UTC}{title}{\def\UTCtitle{#1}}
\define@key{UTC}{subtitle}{\def\UTCsubtitle{#1}}
\define@key{UTC}{shorttitle}{\def\UTCshorttitle{#1}}
\define@key{UTC}{uv}{\def\UTCuv{#1}}
\define@key{UTC}{course}{\def\UTCuv{#1}}
\define@key{UTC}{type}{\def\UTCtype{#1}}
\define@key{UTC}{authors}{\def\UTCauthors{#1}}
\define@key{UTC}{shortauthors}{\def\UTCshortauthors{#1}}
\define@key{UTC}{group}{\def\UTCgroup{#1}}
\define@key{UTC}{supervisor}{\def\UTCsupervisor{#1}}
\define@key{UTC}{semester}{\def\UTCsemester{#1}}
\define@key{UTC}{date}{\def\UTCdate{#1}}
\define@key{UTC}{abstract}{\def\UTCcoverabstract{#1}}
\define@key{UTC}{institution}{\def\UTCinstitution{#1}}
\define@key{UTC}{logo}{\def\UTClogo{#1}}
\define@key{UTC}{headerlogo}{\def\UTCheaderlogo{#1}}
\define@key{UTC}{partnerlogo}{\def\UTCpartnerlogo{#1}}

\newcommand{\utcsetup}[1]{\setkeys{UTC}{#1}}
\utcsetup{
  title={Titre du rapport},
  subtitle={},
  shorttitle={Titre court},
  uv={UV00},
  type={},
  authors={Prénom \textsc{Nom}},
  shortauthors={},
  group={},
  supervisor={},
  semester={},
  date={\today},
  abstract={},
  institution={Université de Technologie de Compiègne},
  logo={},
  headerlogo={},
  partnerlogo={}
}

% Auto-detect authorized UTC artwork placed in branding/
\IfFileExists{branding/logo_UTC.pdf}{\utcsetup{logo={branding/logo_UTC.pdf}}}{}

\AtBeginDocument{%
  \hypersetup{
    pdftitle={\UTCtitle},
    pdfauthor={\ifx\UTCshortauthors\@empty\UTCauthors\else\UTCshortauthors\fi},
    pdfsubject={\UTCsubtitle}
  }%
  % Les filets d'en-tête et de pied utilisent \headwidth ; on le recale sur la
  % largeur de texte finale pour qu'ils occupent toute la largeur même quand la
  % géométrie (marges) est modifiée dans le préambule après le chargement de la classe.
  \setlength{\headwidth}{\textwidth}%
}

% -----------------------------------------------------------------------------
% Running header (dynamic section + sigle UTC + UV) and quiet UTC footer
% -----------------------------------------------------------------------------
\renewcommand{\sectionmark}[1]{\markright{\thesection\quad #1}}
\renewcommand{\subsectionmark}[1]{}

\pagestyle{fancy}
\fancyhf{}
\fancyhead[L]{\footnotesize\scshape\color{UTCgris}\nouppercase{\rightmark}}
\fancyhead[R]{\footnotesize\color{UTCgris}\UTCuv}
\fancyfoot[L]{\footnotesize\color{UTCgris}%
  \ifx\UTCshortauthors\@empty\UTCauthors\else\UTCshortauthors\fi}
\fancyfoot[C]{\small\thepage}

\renewcommand{\headrulewidth}{.45pt}
\renewcommand{\headrule}{%
  {\color{UTCgris}\hrule width\headwidth height\headrulewidth\vskip-\headrulewidth}}
\renewcommand{\footrulewidth}{.75pt}
\renewcommand{\footrule}{%
  {\color{UTCjaune}\hrule width\headwidth height\footrulewidth\vskip 2.8mm}}

\fancypagestyle{plain}{%
  \fancyhf{}%
  \fancyfoot[C]{\small\thepage}%
  \renewcommand{\headrulewidth}{0pt}%
  \renewcommand{\footrulewidth}{.75pt}%
  \renewcommand{\footrule}{%
    {\color{UTCjaune}\hrule width\headwidth height\footrulewidth\vskip 2.8mm}}%
}

% -----------------------------------------------------------------------------
% UTC cover page (inspired by exemple.pdf + top-paper) & compact header
% -----------------------------------------------------------------------------
\newcommand{\UTCmakeTitle}{%
  \ifUTCcompact
    \thispagestyle{plain}%
    \begingroup
      \centering
      \ifx\UTClogo\@empty
        {\small\scshape\color{UTCgris}\UTCinstitution\par}
      \else
        \includegraphics[width=3.8cm,height=1.6cm,keepaspectratio]{\UTClogo}\par
      \fi
      \vspace{3mm}
      {\color{UTCjaune}\hrule height 0.65mm}
      \vspace{3.5mm}
      {\small\bfseries\color{UTCgris}\MakeUppercase{%
        \ifx\UTCtype\@empty\else\UTCtype\ \fi\UTCuv}\par}
      \vspace{2mm}
      {\LARGE\bfseries\color{black}\UTCtitle\par}
      \ifx\UTCsubtitle\@empty\else
        \vspace{1.5mm}{\normalsize\color{UTCgris}\UTCsubtitle\par}
      \fi
      \vspace{3.5mm}
      {\color{UTCjaune}\hrule height 0.65mm}
      \vspace{3mm}
      {\normalsize\UTCauthors
        \ifx\UTCgroup\@empty\else\quad(\UTClabelGroup\ \UTCgroup)\fi\par}
      \vspace{1mm}
      {\small\color{UTCgris}\UTCdate\par}
    \endgroup
    \vspace{5mm}%
  \else
    \hypersetup{pageanchor=false}%
    \begin{titlepage}
      \thispagestyle{empty}
      \centering
      \vspace*{0.9cm}
      % Top logo bar (single UTC logo or UTC + partner/company logo)
      \ifx\UTCpartnerlogo\@empty
        \ifx\UTClogo\@empty
          {\small\scshape\color{UTCgris}\UTCinstitution\par}
        \else
          \includegraphics[width=6.2cm,height=2.4cm,keepaspectratio]{\UTClogo}\par
        \fi
      \else
        \noindent
        \begin{minipage}[c]{.48\linewidth}\raggedright
          \ifx\UTClogo\@empty
            {\small\scshape\color{UTCgris}\UTCinstitution\par}
          \else
            \includegraphics[width=4.8cm,height=2.0cm,keepaspectratio]{\UTClogo}%
          \fi
        \end{minipage}\hfill
        \begin{minipage}[c]{.48\linewidth}\raggedleft
          \includegraphics[width=4.4cm,height=2.0cm,keepaspectratio]{\UTCpartnerlogo}%
        \end{minipage}\par
      \fi

      \vfill

      % Full-width double yellow rules framing UV and title (UTC signature)
      {\color{UTCjaune}\hrule height 0.75mm}
      \vspace{0.85cm}
      {\Large\bfseries\color{black}\MakeUppercase{%
        \ifx\UTCtype\@empty\else\UTCtype\ \fi\UTCuv}\par}
      \vspace{0.45cm}
      \begin{minipage}{0.92\textwidth}
        \centering
        {\fontsize{24}{30}\selectfont\bfseries\color{black}\UTCtitle\par}
        \ifx\UTCsubtitle\@empty\else
          \vspace{0.4cm}{\large\color{UTCgris}\UTCsubtitle\par}
        \fi
      \end{minipage}\par
      \vspace{0.85cm}
      {\color{UTCjaune}\hrule height 0.75mm}

      \vspace{1.15cm}
      {\large\UTCauthors\par}
      \ifx\UTCgroup\@empty\else
        \vspace{0.25cm}{\small\color{UTCgris}(\UTClabelGroup\ \UTCgroup)\par}
      \fi
      \ifx\UTCsupervisor\@empty\else
        \vspace{0.3cm}{\small\color{UTCgris}\UTClabelSupervised\ \UTCsupervisor\par}
      \fi

      \ifx\UTCcoverabstract\@empty\else
        \vspace{1.2cm}
        \begin{minipage}{0.84\textwidth}
          \centering\small\bfseries\UTCcoverabstract\par
        \end{minipage}\par
      \fi

      \vfill

      \ifx\UTClogo\@empty\else
        {\small\color{UTCgris}\UTCinstitution\par}
        \vspace{0.18cm}
      \fi
      \ifx\UTCsemester\@empty\else
        {\small\color{UTCgris}\UTCsemester\par}
        \vspace{0.18cm}
      \fi
      {\small\color{UTCgris}\UTCdate\par}
      \vspace*{0.9cm}
    \end{titlepage}
    \hypersetup{pageanchor=true}%
  \fi
}

% -----------------------------------------------------------------------------
% Standalone table of contents & helper macros
% -----------------------------------------------------------------------------
\newcommand{\UTCmakeToc}{%
  \pagenumbering{roman}%
  \begingroup
    \small
    \tableofcontents
  \endgroup
  \thispagestyle{empty}%
  \clearpage
  \pagenumbering{arabic}%
}

\newcommand{\UTCmakeLists}{%
  \clearpage
  \listoffigures
  \vspace{1.5em}
  \listoftables
  \clearpage
}

\newcommand{\UTCbibliography}[2][plain]{%
  \phantomsection
  \addcontentsline{toc}{section}{\refname}%
  \bibliographystyle{#1}%
  \bibliography{#2}%
}

\endinput
