\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{tangbook}[2026/12/18 Tang 2 title and front matter]
\LoadClass[10pt,twoside,openany]{book}
\RequirePackage[paperwidth=185mm,paperheight=260mm,inner=14mm,outer=13.5mm,top=18mm,bottom=15mm,headheight=12pt,headsep=3mm]{geometry}
\RequirePackage{booksemantic}
\RequirePackage{bookmark}
\raggedbottom
\setlength{\parindent}{2em}
\setlength{\emergencystretch}{1.5em}
\setlength{\parskip}{0pt}
\renewcommand{\chaptername}{第}
\pagestyle{plain}
\newcommand\TangMark[2]{\phantomsection\pdfbookmark[0]{#1}{#2}}
\newcommand\TangFront[2]{\clearpage\thispagestyle{empty}\TangMark{#1}{#2}}
\newcommand\TangFrontTitle[1]{\par\vspace*{6mm}\begin{center}\Large\bfseries #1\end{center}\vspace{2mm}}
\newcommand\TangPrefaceContinuation[1]{\clearpage\smallskip}
\newenvironment{sourceprose}{\par\ignorespaces}{\par}
\newenvironment{sourcepublication}{\par\small\ignorespaces}{\par}
\newenvironment{sourcecredits}{\begin{center}\small}{\end{center}}
\newenvironment{sourcesignature}{\begin{flushright}}{\end{flushright}}
\newcommand\TangTOCStart{\clearpage\TangMark{目录}{tangcontents}\TangFrontTitle{目\qquad 录}}
\newcommand\TangTOCPage{\clearpage}
\newcommand\TangTOCPart[1]{\smallskip\noindent\textbf{#1}\par\smallskip}
\newenvironment{tangcolumns}{\noindent\begin{minipage}[t]{.483\textwidth}\footnotesize\setlength\parindent{0pt}}{\end{minipage}\par}
\newcommand\TangColumn{\end{minipage}\hfill\begin{minipage}[t]{.483\textwidth}\footnotesize\setlength\parindent{0pt}}
\newcommand\TangTOCText[2]{\ifcsname r@tang-print-#2\endcsname\hyperref[tang-print-#2]{#1}\else#1\fi}
\newcommand\TangTOCLine[3]{\par\noindent\ifnum#1<0\bfseries\else\ifnum#1>1\hspace*{.8em}\fi\fi\TangTOCText{#2}{#3}\nobreak\dotfill\TangTOCText{#3}{#3}\par\normalfont}
\newcommand\TangPart[2]{\clearpage\thispagestyle{empty}\TangMark{第#1篇 #2}{tangpart:#1}\vspace*{28mm}\begin{center}\Large\bfseries 第#1篇\par\medskip #2\end{center}\vspace*{7mm}}
\newcommand\TangChapter[2]{\clearpage\setcounter{page}{#1}\refstepcounter{chapter}\phantomsection\label{tang-print-#1}\pdfbookmark[0]{第\thechapter 章 #2}{tang-chapter-\thechapter}\begin{center}\Large\bfseries 第\thechapter 章\quad #2\end{center}\medskip}
\renewcommand\mainmatter{\clearpage\@mainmattertrue\pagenumbering{arabic}}
\pdfstringdefDisableCommands{\def\quad{ }\def\qquad{ }\def\enspace{ }}
\endinput
