\NeedsTeXFormat{LaTeX2e}
\ProvidesClass{ReviewResponse}[2022/02/23 Review Response - He Shangyang]

% --- 基础设置 ---
\newlength{\ReviewBoxWidth}
\setlength{\ReviewBoxWidth}{170mm} % 核心宽度
\setlength{\fboxrule}{1pt}         % 边框粗细
\setlength{\fboxsep}{3pt}          % 内容与边框的间距
\newcommand{\ReviewBoxContentWidth}{\dimexpr\ReviewBoxWidth-2\fboxsep-2\fboxrule\relax}

\LoadClass[onecolumn,a4paper]{article}

% --- 宏包加载 ---
% style=ieee 符合工程类回复习惯，resetnumbers=true 是关键
\RequirePackage[backend=biber, style=ieee, natbib=false, dashed=false]{biblatex}
\RequirePackage{geometry}
\geometry{right=2cm, top=2cm, left=2cm, bottom=2cm}
\RequirePackage{xcolor} % 只需要这一个颜色包
\RequirePackage{caption}
\captionsetup[figure]{name={Fig.},labelsep=period, font={small}}
\captionsetup[table]{name={Table},labelsep=period, font={small}}
\RequirePackage{tabularx}
\RequirePackage{xparse}

% --- 自定义蓝色字环境，同时标蓝引用 ---
\newcommand{\bluetext}[1]{{\color{blue}\hypersetup{linkcolor=blue, citecolor=blue}#1\hypersetup{linkcolor=black, citecolor=black}}}

% --- 自定义自动参考文献目录 ---
% 统一文献条目字号
\renewcommand*{\bibfont}{\small}

% 统一小字号标题
\defbibheading{subbibliography}[\refname]{%
	\par\noindent{\bfseries\small #1}%  <-- 取消缩进
	\vspace{-0.7em}%
}

% 自动参考文献目录封装
\newcommand{\printsubbib}{
	\printbibliography[heading=subbibliography,title={References}]
}

% --- 自定义手动参考文献目录环境 ---
\usepackage{needspace}
\usepackage{enumitem} % 控制 enumerate 的样式
\newlist{refEnum}{enumerate}{1} % 定义一个新的列表环境
\setlist[refEnum]{%
	label={[\arabic*]},        % 编号格式为 [1], [2], ...
	leftmargin=2.em,          % 控制整个编号区域宽度，适配 [10]
	labelwidth=1.4em,            % 编号框的宽度
	labelsep=0.4em,            % 编号与正文的间距
	align=left,                % 编号左对齐
	itemsep=0em,               % 条目之间的垂直间距
	parsep=0pt,                % 段内段落间距
	topsep=0.4em,              % 列表与正文之间的间距
}
\newenvironment{reference}
{
	\needspace{1\baselineskip}
	\par\noindent{\bfseries\small References}\vspace{-0.7em}%
	\begin{refEnum}\small
}
{
	\end{refEnum}\par
}



% --- 全局逻辑 ---
\newif\if@isFirstTarget \@isFirstTargettrue

% 1. 标题
\renewcommand{\maketitle}{%
    \begin{center}
        \fontsize{18}{20}\fontseries{b}\selectfont
        \@title
    \end{center}
}

% 2. 正文与段落
\renewcommand{\normalsize}{\fontsize{11pt}{14pt}\fontseries{m}\selectfont}
\setlength{\parskip}{1em}

% 3. 文章信息表格
\newcommand{\PaperDeta}[2]{
    \begin{center}
        \fontsize{8}{10}\selectfont
        \begin{table}[h]
            \begin{tabularx}{\ReviewBoxWidth}{|p{4cm}X|}
                \hline
                \textbf{Paper title:} & #1 \\
                \textbf{Manuscript number:} & #2 \\ \hline
            \end{tabularx}
        \end{table}
    \end{center}
}

% 4. 回复对象 (Editor/Reviewer X)
\newcommand{\ReplyTarget}[1]{
    % 逻辑部分：处理引用和分页
    \if@isFirstTarget
        \global\@isFirstTargetfalse
        \begin{refsection}
    \else
        \end{refsection}
        \clearpage
        \begin{refsection}
    \fi
    % 绘图部分
    \par\vspace{1em}
    \noindent 
    {\centering
        \fcolorbox{black}{blue!45}{%
            \makebox[\ReviewBoxContentWidth][c]{%
                \fontsize{14}{10}\fontseries{b}\selectfont #1%
            }%
        }%
    \par}
    \nopagebreak
}

% 5. 总体评价
\newcommand{\OverallComment}[1]{
    \par
    \nointerlineskip      % 1. 清除行间距
    \vspace{-\fboxrule}   % 2. 向上移动一个边框宽
    \vspace{-\parskip}    % 3. 抵消段落间距 (关键修正)
    \noindent
    {\centering
        \fcolorbox{black}{white}{%
            \parbox{\ReviewBoxContentWidth}{%
                \fontsize{11}{15}\selectfont
                \color{blue}%
                \setlength{\parskip}{0.5em}%
                \setlength{\parsep}{0em}%
                #1%
            }%
        }%
    \par}
    \vspace{1em}
}

% 5. 具体分点评论
\NewDocumentCommand{\CommentBox}{ m m }{%
	\par\vspace{1em}
	
	\noindent\makebox[0pt][l]{%
		\begin{minipage}{\textwidth}
			\noindent
			
			% 标题栏
			\fcolorbox{black}{black!10}{%
				\makebox[\ReviewBoxContentWidth][l]{%
					\fontsize{14}{10}\fontseries{b}\selectfont #1
				}%
			}
			\par
			
			\nointerlineskip
			\vspace{-\fboxrule}
			\vspace{-\parskip}
			
			% 内容栏
			\fcolorbox{black}{white}{%
				\parbox{\ReviewBoxContentWidth}{%
					\fontsize{11}{15}\selectfont
					\color{blue}%
					#2%
				}%
			}
		\end{minipage}
	}
	
	\vspace{1em}
}


\AtEndDocument{\end{refsection}}
