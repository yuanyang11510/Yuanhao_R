#' \documentclass{article}
#' 
#' % 目前用knitr包的命令生成的.tex文件中，导言区自动加入的宏包只有graphicx和xcolor，其他宏包需要手动加载
#' \usepackage[scheme = plain]{ctex}
#' \usepackage[margin=1em,paperheight=8cm,paperwidth=12cm]{geometry}
#' \usepackage{booktabs} % print.xtable()、kable()、kbl()等命令中如果设置booktabs = TRUE，需要加载booktabs宏包
#' \usepackage{array} % collapse_rows()命令会在tabular环境的对齐参数中输出">{}"内容，这需要加载array宏包
#' \usepackage{multirow} % collapse_rows()命令可能会输出"multirow"命令，这需要加载multirow宏包
#' 
#' \graphicspath{{../}} % 见下文plot-example代码块的注释
#' 
#' \usepackage[colorlinks=true,linkcolor=blue,anchorcolor=blue,citecolor=blue,urlcolor=red]{hyperref}
#' \usepackage[style=langsci-unified]{biblatex}
#' \addbibresource{../../../Yuanhao_References/AllDoc.bib}
#' %* 关于\addbibresource{}命令的相对路径设置，见文件"test2.Rnw"中该命令的注释
#' 
#' % 自定义计数器
#' \newcounter{Counter}
#' \newcounter{SubCounter}[Counter]
#' % countersstarted的部分受了ChatGPT的启发
#' \newif\ifcountersstarted
#' \countersstartedfalse
#' \newcommand{\counter}{
#'     \stepcounter{Counter}
#'     \countersstartedfalse
#'     （\arabic{Counter}）%
#' }
#' \newcommand{\counters}{
#'     \ifcountersstarted
#'     \else
#'         \stepcounter{Counter}
#'         \countersstartedtrue
#'     \fi
#'     \stepcounter{SubCounter}
#'     （\arabic{Counter}.\arabic{SubCounter}）%
#' }
#' 
#' % 以下注释来自ChatGPT和VS Code的自动补全
#' % （一）Sweave是R语言中一种用于将R代码与LaTeX文档结合起来的工具。它可以让你在LaTeX文档中嵌入R代码，执行代码，并将计算结果自动插入文档，最终生成PDF等格式的文件。它的名字可以理解为S + weave（编织），即把代码、分析结果和文字编织在一起。
#' % .Rnw是与Sweave配套使用的源文件格式，普通的.tex文件只能包含LaTeX内容，而.Rnw文件允许嵌入R代码。
#' % Sweave会：
#' % 1.读取.Rnw文件；
#' % 2.找到其中的R代码块；
#' % 3.执行R代码；
#' % 4.根据代码块的选项决定是否显示代码、结果、警告等；
#' % 5.将R的执行结果插入LaTeX文档；
#' % 6.生成一个.tex文件；
#' % 7.最后通过LaTeX编译生成PDF。
#' 
#' % （二）原始Sweave是R自带的utils包中的功能，因此不需要额外安装Sweave包，使用方式如下：
#' % 假设有一个test.Rnw，在另一个.R文件中执行：
#'     % utils::Sweave(
#'     %     file = "./Rnw/test.Rnw",
#'     %     output = "./Tex/test.tex"
#'     % )
#' % 会生成：
#'     % test.tex
#' % 然后再用LaTeX编译.tex文件：
#'     % tools::texi2pdf(
#'     %     "./Tex/test.tex",
#'     %     quiet = FALSE,
#'     %     clean = FALSE
#'     % )
#' % 或者使用tinytex提供的接口：
#'     % tinytex::latexmk(
#'     %     "./Tex/test.tex",
#'     %     engine = "xelatex"
#'     % )
#' % 两者都需要在当前环境中存在Sweave.sty文件。
#' 
#' % （三）Sweave是比较早期的R文档生成工具，后来出现了knitr，功能更丰富，支持R Markdown、LaTeX、HTML等多种形式，使用方法如下：
#' % 假设有一个test.Rnw，在另一个.R文件中执行：
#'     % library(knitr)
#' % 接下来可以使用knitr包中提供的各种函数来处理.Rnw文件，比如：
#' % （1）只生成.tex文件：
#'     % knitr::knit(
#'     %     input = "./Rnw/test.Rnw",
#'     %     output = "./Tex/test.tex"
#'     % )
#' % 就会生成：
#'     % test.tex
#' % 之后的操作和Sweave相同。
#' 
#' % （2）直接生成.pdf文件：
#'     % knit2pdf(
#'     %     input = "./Rnw/test.Rnw",
#'     %     output = "./Tex/test.tex",
#'     %     compiler = "xelatex"
#'     % )
#' 
#' % （3）同时生成.tex和.pdf文件：
#'     % knit2pdf(
#'     %     input = "./Rnw/test.Rnw",
#'     %     output = "./Tex/test.tex",
#'     %     compiler = "xelatex",
#'     %     clean = FALSE
#'     % )
#' % 建议在调试阶段使用clean = FALSE，这样保留.tex、.log、.aux等文件；确认正常之后，再改为clean = TRUE。
#' 
#' % （4）从.Rnw文件中提取R代码
#'     % purl(
#'     %     input = "./Rnw/test.Rnw",
#'     %     output = "./R/test.R",
#'     %     documentation = 0
#'     % )
#' % 默认会生成：
#'     % test.R
#' % 其中documentation参数有三个取值：
#'     % documentation = 1（默认值），保留代码块的名称、选项等，以注释形式呈现。
#'     % documentation = 0，不保留文档文本，也不保留代码块名称、选项，只保留R代码。
#'     % documentation = 2，把.Rnw文件中的其他文字也保留为#'注释（roxygen风格）。
#' % purl()相当于knitr版本的Stangle()。
#' % 代码块中注释的内容也属于R代码的一部分，也会被提取到.R文件中。
#' 
#' % （四）代码块（chunck）
#' % 在.Rnw文件中，一个最基本的R代码块写成：
#'     % <<>>=
#'     % R代码
#'     % @
#' % 比如在一个.Rnw文件中，存在以下代码块：
#' %     <<>>=
#' %     1 + 1
#' %     @
#' % 当执行：
#'     % knitr::knit("test.Rnw")
#' % knitr会执行1 + 1，并将结果插入生成的.tex文件中：
#'     % \begin{Schunk}
#'     % \begin{Soutput}
#'     % [1] 2
#'     % \end{Soutput}
#'     % \end{Schunk}
#' % 最终编译成.pdf文件后，正文中显示：
#'     % [1] 2
#' % 其中Schunk、Sinput、Soutput等环境与Sweave风格的输出格式有关，实际生成内容可能因使用的工具和设置而有所不同。
#' 
#' % （五）代码块中的选项（Chunk options）
#' % 代码块可以在<<和>>之间设置参数：
#'     % 选项 ; 默认值 ; 含义
#'     % echo ; TRUE ; 是否显示R源代码
#'     % eval ; TRUE ; 是否执行R代码
#'     % results ; "markup" ; 如何处理代码输出
#'     % include ; TRUE ; 是否将代码块及其输出包含在文档中
#'     % message ; TRUE ; 是否显示message
#'     % warning ; TRUE ; 是否显示warning
#'     % error ; FALSE ; 是否允许错误发生后继续
#'     % comment ; "##" ; 普通输出前添加的前缀
#'     % fig ; TRUE ; 是否处理图形输出
#'     % cache ; FALSE ; 是否缓存代码执行结果
#' 
#' \begin{document}
#' 
#' \counters
#' 设置include = FALSE，这段代码会执行，但是代码本身（echo参数控制）、结果（results参数控制）、消息（message参数控制）、警告（warning参数控制）、图形（fig.show参数控制）等都不会被写入.pdf文件。所以它通常用于初始化，只是为后续代码准备运行环境（比如加载包、设置变量）。\\
#' 为了便于识别代码块的功能，代码块也可以命名。\\
#' 可以给每个代码块单独指定参数，也可以在开头设置全局默认值，局部代码块的选项需要与默认值不同时，可以单独覆盖。
## ----set,include=FALSE--------------------------------------------------------
# 以下opts_chunk全局设置的代码块选项参数都取默认值，只是为了演示如何设置全局默认值。
opts_chunk$set(
    echo = TRUE,
    message = TRUE,
    warning = TRUE
)

library(tidyverse)
library(readxl)
library(xtable)
library(knitr)
library(kableExtra)
library(stargazer)
library(Hmisc)

x <- 1:10

#' 
#' \newpage
#' 
#' \counters
#' 后面的代码块就可以使用先前这个代码块中创建的变量。\\
## -----------------------------------------------------------------------------
mean(x)

#' 
#' \newpage
#' 
#' \stepcounter{Counter}
#' \counters
#' 设置results = ``markup''，这是默认的处理方式：将结果按照正常的文档输出格式插入。
## ----results = "markup"-------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")

#' 
#' \newpage
#' 
#' \counters
#' 设置results = ``asis''，R代码块中的内容会被当成\LaTeX{}代码参与编译，而不是作为普通文字直接输出。
## ----results = "asis"---------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")

#' 
#' % （1）print()命令的输出有几个特点：
#' %     (a) "[1]"是print()自动添加的元素序号。
#' %     (b) 字符串两侧的引号是print()为了显示字符向量而添加的引号。
#' %     (c) 字符串中的转义符"\"在R解析字符串的阶段会被转义为"\\"，而print()显示字符串时，会使"\\"显示为"\"，但不会执行其转义功能，因此"\\"只会被显示为两个字符"\\"，而"\n"只会被显示为两个字符"\n"，而不会执行其换行功能。
#' % 因此上述print()命令的输出内容为：[1] "\textbf{Hello}"（包括引号）。
#' % 由于代码块选项中设置了results = "asis"，因此该形式会作为LaTeX命令用于编译,在.pdf文件中显示为：
#'     % [1] ”Hello”（字体加粗）
#' % 注意几个细节：
#' %     (a) 开头的"[1]"来自print()自动添加的元素序号。
#' %     (b) 右引号是"导致的，"在LaTeX中会输出右引号。
#' %     (c) 大括号在LaTeX中属于特殊字符，单独使用不会输出内容（如果要输出大括号，在LaTeX中需要使用\{和\}）。
#' %     (d) 如果在print()中加入"\n"，会导致输出.pdf文件时报错，因为"\n"当中的"\"在LaTeX中是转义符，不能单独使用（如果要输出"\"，在LaTeX中需要使用命令\textbackslash{}）。
#' 
#' % （2）cat()命令的输出有几个特点：
#' %     直接输出字符内容，不添加序号、引号，转义符会发挥作用。
#' % 因此上述cat()命令的输出内容为：\textbf{Hello}（没有序号、引号，且换行符\n发挥了作用）。
#' % 由于代码块选项中设置了results = "asis"，因此该形式会作为LaTeX命令用于编译,在.pdf文件中显示为：
#' %     Hello（字体加粗）
#' % 注意：
#'     % 如果在cat()中使用单个"\"，要么会导致"\"使得之后紧跟的字符发生转义，无法达到输出"\"的目的（比如此处如果只使用"\textbf"，会使得"\t"整体在.pdf文件中输出"ext"），要么会因为"\"和之后紧跟的字符无法组成转移命令，而直接报错（比如cat("\e")在R中会直接报错），因此使用cat()时，如果想要输出"\"，要记得使用转义符，这和print()不同，print()中输入的单个"\"会直接输出为单个"\"。
#' 
#' % 结论：如果希望在.Rnw文件中通过R代码动态生成LaTeX代码，通常应该使用cat()，而不是print()。在使用cat()时，要注意使用转义符输出"\"，使其作为后续LaTeX命令的一部分参与编译。
#' 
#' \newpage
#' 
#' \counters
#' 设置results = ``hide''，隐藏输出，但代码仍执行。
## ----results = "hide"---------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")

#' 
#' \newpage
#' 
#' \counters
#' 设置results = ``hold''，暂存输出，将结果集中到代码块末尾。
## ----results = "hold"---------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")

#' 
#' \newpage
#' 
#' \counter
#' 生成图片的代码块，设置fig.width=6、fig.height=4，表示图片宽度为6英寸，高度为4英寸。\\
## ----plot-example,fig.show = "asis",fig.width=6,fig.height=4------------------
plot(1:10)

#' 
#' % （1）fig.show参数有"asis"、"hold"、"hide"、"animate"等取值：
#'     % "asis"：直接显示图形输出（默认值）。
#'     % "hold"：暂存图形输出，将结果集中到代码块末尾。
#'     % "hide"：隐藏图形输出，但代码仍执行。
#'     % "animate"：将图形输出作为动画帧。
#' %* （2）在.R文件中运行knit()、knit2pdf()、rnw2pdf()等函数时，生成的图片会以.pdf的格式被存放在.R文件当前的工作路径下的figure文件夹中（.Rnw文件的代码块中的getwd()则会返回.Rnw文件所在的路径），此处由于设置了代码块名称为plot-example，因此图片文件名为plot-example-1.pdf，如果没有设置代码块名称，图片文件名为unnamed-chunk-6-1.pdf，其中的“6”是代码块的次序，计算的方式暂时还没有弄清楚，“1”是同一个代码块中生成的图片的次序。生成的.tex文件中会包含\includegraphics[]{}命令，必选参数中的路径会从figure文件夹开始。
#' %* （3.1）运行knit2pdf()函数会将编译时的工作路径切换到输出的.tex文件所在路径下，一旦.tex文件和figure文件夹不在同一级，就会导致LaTeX无法在其中找到figure文件夹中的图片，从而导致报错。解决方法是在导言区添加\graphicsphath{{../}}，使得LaTeX在.tex文件所在路径下找不到图片时，可以回到上一层路径下寻找figure文件夹，从而找到图片。
#' %* （3.2）但这种做法只是临时性的补救措施，假设knit2pdf()函数的输出路径变成"./Tex1/Tex1_1/test.tex"，导言区的搜索路径就要相应改成\graphicspath{{../../}}}。
#' %* （4）运行rnw2pdf()函数和latexmk()函数时，工作路径不会切换到输出的.tex文件所在路径下，而是保持在当前的工作路径下，因此即使不添加\graphicspath{{../}}，也可以正常编译。
#' %* （5）\addbibresource{}命令中参考文献.bib文件的相对路径和\graphicspath{}命令中图片的相对路径的设置逻辑不同，见文件"test2.Rnw"中\addbibresource{}命令的注释。
#' 
#' \newpage
#' 
#' \counters
#' 载入表格数据。
## -----------------------------------------------------------------------------
data("mtcars",envir = environment())
df <- mtcars[1:3, 1:6]
df1 <- read_xlsx("../Xlsx/test.xlsx",sheet = 1)
df2 <- read_xlsx("../Xlsx/test.xlsx",sheet = 2)

#' 
#' \newpage
#' 
#' \counters
#' 使用xtable包自动化生成表格的\LaTeX{}代码。
## ----echo = TRUE,results = "hold",comment = ""--------------------------------
# R代码
# xtable:df
cat("（0）xtable:df\n")
print(
    xtable(
        df,
        caption = "Example with \\texttt{xtable}",
        label = "tab:xtable_df",
        align = c("r",rep("c",ncol(df))),
        digits = c(0,rep(1,3),rep(2,3)),
        display = c("s","f","d","e","E","f","fg")
    ),
    caption.placement = "top",
    table.placement = "htbp",
    booktabs = T,
    comment = FALSE,
    timestamp = NULL
)
# xtable:df1
cat("\n（1）xtable：df1\n")
print(
    xtable(df1,caption = "Xlsx\\_\\{1\\}"),
    caption.placement = "top",
    table.placement = "htbp",
    booktabs = T,
    include.rownames = FALSE,
    comment = FALSE,
    timestamp = NULL
)
# xtable：df2
cat("\n（2）xtable：df2\n")
print(
    xtable(df2,caption = "Xlsx\\textbackslash{}2"),
    caption.placement = "top",
    table.placement = "htbp",
    booktabs = T,
    include.rownames = FALSE,
    comment = FALSE,
    timestamp = NULL
)

# LaTeX代码

#' 
#' \newpage
#' 
## ----echo = FALSE,results = "asis"--------------------------------------------
# xtable：df
print(
    xtable(
        df,
        caption = "Example with \\texttt{xtable}",
        label = "tab:xtable_df",
        align = c("r",rep("c",ncol(df))),
        digits = c(0,rep(1,3),rep(2,3)),
        display = c("s","f","d","e","E","f","fg")
    ),
    caption.placement = "top",
    table.placement = "htbp",
    booktabs = T,
    comment = FALSE,
    timestamp = NULL
)
# xtable：df1
print(
    xtable(df1,caption = "Xlsx\\_\\{1\\}"),
    caption.placement = "top",
    table.placement = "htbp",
    booktabs = T,
    include.rownames = FALSE,
    comment = FALSE,
    timestamp = NULL
)
# xtable：df2
print(
    xtable(df2,caption = "Xlsx\\textbackslash{}2"),
    caption.placement = "top",
    table.placement = "htbp",
    booktabs = T,
    include.rownames = FALSE,
    comment = FALSE,
    timestamp = NULL
)

#' 
#' % （1）xtable()函数本身已经可以输出LaTeX代码，但一些更加复杂的参数无法直接在xtable()函数中设置，必须在print.xtable()方法中设置。
#' % （2）使用xtable()函数搭配print()函数的逻辑是：xtable()函数先将R对象转换为xtable类型的对象，print()函数再将xtable对象转换为LaTeX代码。print()是一个泛型（generic）函数，根据输入对象的类型（class），决定调用哪个方法（method），此处输入对象的类型为xtable，因此print()会调用print.xtable()方法，这会改变函数的参数结构，比如booktabs参数其实是print.xtable()方法而非print.default()方法的参数，这就是为什么有时候也可以看到print.xtable()的写法。
#' % （3）xtable()的常用参数：
#'     % 参数 ; 作用
#'     % x ; 需要转换的R对象
#'     % caption ; 表格标题
#'     % label ; LaTeX表格标签，用于交叉引用
#'     % align ; 设置各列的对齐方式
#'     % digits ; 设置数值的小数位数
#'     % display ; 设置各列数据的显示格式
#' % 注意几个细节：
#'     % （1）caption参数中，转义符的使用规则和前文的cat()函数相同。
#'     % （2）align、digits、display参数默认考虑行名列，输入向量的长度通常是数据框的列数加1，可以通过设置print.xtable()方法的include.rownames = FALSE来取消输出行名列，此时输入向量的长度等于数据框的列数。
#'     % （3）digits参数中，在设置display参数为"e"、"E"时，digits参数的含义是科学记数法中的有效数（significand）/尾数部分（mantissa）的小数位数（另一个部分是指数部分（exponent））。如果digits参数设置为负数，负号的效果等同于将display参数设置为"E"，相应的列数据会显示为科学计数法，负数的绝对值变为科学计数法中有效数的小数位数。
#'     % （4）display参数中可选的格式有：
#'         % 格式 ; 含义
#'         % s ; 字符串
#'         % d ; 整数
#'         % f ; 小数
#'         % e ; 科学计数法（小写e）
#'         % E ; 科学计数法（大写E）
#'         % g ; 自动选择最合适的格式（e或f）
#'         % G ; 自动选择最合适的格式（E或f）
#'         % fg ; 小数，但是此时digits参数的含义变为有效数字的位数，而不是小数位数
#' % （4）print.xtable()方法的常用参数：
#'     % 参数 ; 作用
#'     % x ; 需要转换为LaTeX代码的xtable对象
#'     % type ; 指定输出格式，默认值为"latex"，也可以设置为"html"
#'     % file ; 指定将生成的代码保存到文件
#'     % append ; 控制写入文件时是否将内容添加到现有文件末尾，默认值为FALSE，即覆盖写入
#'     % ===============================================================================
#'     % floating ; 控制是否生成浮动环境（table环境），默认值为TRUE
#'     % floating.environment ; 指定浮动环境的名称，默认值为"table"
#'     % table.placement ; 控制浮动表格的位置，默认值为"ht"，常见的设置为"htbp"
#'     % caption.placement ; 控制表格标题的位置，默认值为"bottom"，还可以设置为"top"
#'     % caption.width ; 控制标题的宽度，默认值为NULL，当不为NULL时，xtable会使用LaTeX的parbox环境包装标题，适合标题比较长、需要控制换行宽度的情况
#'     % latex.environments ; 指定包围tabular环境的LaTeX环境（size参数控制的作用域在更里面一层，table浮动体环境在更外面一层），默认值为"center"，当设置为"center"时，会进行特别的处理，将其转换为放置在tabular环境之前的\centering
#'     % tabular.environment ; 指定实际用于排列表格内容的环境，默认值为"tabular"，还可以设置为"tabularx"、"longtable"等，注意longtable不能放在table浮动环境中，因此必须显式设置floating = FALSE，否则会报错
#'     % ===============================================================================
#'     % size ; 在tabular环境开始之前插入指定命令（latex.environments参数控制的环境、table浮动体环境依次在更外面一层），常用来设置表格的字体大小，实际输出内容中会使用\begingroup...\endgroup标示出指定命令的作用域。如果不提供命令开头的反斜杠（注意要写成"\\"），xtable会自动在命令前加上反斜杠，但命令内部的反斜杠需要自己添加；另外，命令不限于控制字体大小的命令，比如也可以设置为"small\\renewcommand{\\arraystretch}{1.2}"
#'     % scalebox ; 使用LaTeX的\scalebox缩放表格，常见用途是缩小过宽的表格，比如设置为scalebox = 0.8
#'     % width ; 控制表格的宽度，width不能用于普通的tabular或longtable，而是适用于支持宽度参数的环境，例如tabular*和tabularx
#'     % ===============================================================================
#'     % hline.after ; 控制水平线的位置，默认值为c(-1,0,nrow(x))，表示在表头前（表格最上方）、表头后（列名行下方）、表格最下方各画一条水平线，如果想要在相应的行之后画水平线，在向量中添加行位置对应的数字即可。如果设置booktabs = TRUE，添加的水平线会根据位置分别使用\toprule、\midrule、\bottomrule命令，否则全部使用\hline命令
#'     % booktabs ; 默认值为FALSE，使用LaTeX的booktabs宏包的三种命令\toprule、\midrule、\bottomrule替代普通的\hline
#'     % add.to.row ; 在指定的行之后插入额外的LaTeX命令，结构为：list(pos = list(...),command = c(...))，pos和command的长度必须相同，表示位置和命令一一对应，关于行位置和对应的标号，参见上文hline.after参数的说明
#'     % only.contents ; 只输出表格的内容行，而不输出表格的外围结构（tabular环境），适合需要自行编写LaTeX表格结构的情况
#'     % ===============================================================================
#'     % NA.string ; 控制缺失值NA的显示形式，默认值为""，即留空
#'     % sanitize.text.function ; 处理表格中的文本内容，尤其是LaTeX中具有特殊意义的字符，比如"&"、"_"、"%"等，xtable默认会对文本进行转义，使其在后续编译时可以正常打印，如果设置sanitize.text.function = identity，相当于关闭默认文本转义，如果文本中包含LaTeX特殊字符，这种做法可能导致编译错误
#'     % sanitize.rownames.function ; 原理和sanitize.text.function类似，处理行名的文本内容
#'     % sanitize.colnames.function ; 原理和sanitize.text.function类似，处理列名的文本内容
#'     % ===============================================================================
#'     % include.rownames ; 控制是否输出行名列，默认值为TRUE
#'     % include.colnames ; 控制是否输出列名行，默认值为TRUE
#'     % rotate.rownames ; 将行名垂直排列，默认值为FALSE
#'     % rotate.colnames ; 将列名垂直排列，默认值为FALSE，当列名比较长、列数比较多时很有用
#'     % ===============================================================================
#'     % math.style.negative ; 控制负数的负号是否使用数学模式，默认值为FALSE
#'     % math.style.exponents ; 控制科学计数法在LaTeX中的显示方式，默认值为FALSE
#'     % ===============================================================================
#'     % print.results ; 控制是否将生成的代码打印到标准输出，默认值为TRUE，打印生成的代码，如果设置为FALSE，只返回字符向量，用于后续处理
#'     % comment ; 控制是否在LaTeX代码开头生成版本和时间戳注释，默认值为TRUE
#'     % timestamp ; 控制注释中的时间戳，默认值为data()，也就是当前日期和时间，可以通过设置timestamp = NULL来关闭时间戳
#' 
#' \newpage
#' 
#' \counters
#' 使用knitr、kableExtra等包自动化生成表格的\LaTeX{}代码。
## ----echo = TRUE,results = "hold"---------------------------------------------
# R代码
# knitr：df
cat("（1）kable：df\n")
print(
    kable(
        df, 
        format = "latex",
        caption = "Example with \\texttt{knitr}",
        label = NA,
        position = "htbp",
        booktabs = T
    )
)
# kableExtra：df
cat("\n（2）kableExtra：df\n")
print(
    kbl(
        df,
        format = "latex",
        caption = "Example with \\texttt{kableExtra}",
        label = NA,
        position = "htbp",
        booktabs = T
    )
)

# LaTeX代码

#' 
#' % 注意：kable()、kbl()函数输出的结果必须使用print()函数才能在代码块中显示出来。
#' 
## ----echo = FALSE,results = "asis"--------------------------------------------
# knitr：df
kable(
    df, 
    format = "latex",
    caption = "Example with \\texttt{knitr}",
    label = NA,
    position = "htbp",
    booktabs = T
)
# kableExtra：df
kbl(
    df,
    format = "latex",
    caption = "Example with \\texttt{kableExtra}",
    label = NA,
    position = "htbp",
    booktabs = T
)

#' 
#' % （1）kable()、kbl()函数将很多类似print.xtable()方法的参数纳入了参数结构，因此很多时候，单独使用kable()、kbl()函数就可以达到print.xtable()方法的效果。
#' % （2）kable()、kbl()函数的常用参数，比照上文xtable()函数和print.xtable()方法的参数顺序呈现：
#'     % 参数 ; 注释
#'     % x ; 相当于xtable()函数的x参数
#'     % caption ; 相当于xtable()函数的caption参数，print.xtable()方法和kable()/kbl()函数都有各自的一套机制控制caption和table浮动环境的共现与否：print.xtable()方法中，caption参数设置与否不会影响table浮动环境的出现与否，后者由floating参数控制，但是如果设置floating = FALSE，即使xtable()函数中设置了caption参数，输出的LaTeX代码中也不会包含caption；kable()/kbl()函数中，caption参数的设置与否会影响table浮动环境的出现与否：如果不设置caption参数，输出的LaTeX代码中不会包含table浮动环境，如果设置了caption参数，输出的LaTeX代码中会包含table浮动环境。如果要使得caption不出现、table浮动环境出现，print.xtable()方法只需要在xtable()函数中设置caption = NULL（floating参数默认为TRUE）；kable()/kbl()函数需要设置caption = NULL、table.env = "table"
#'     %# caption.short ; 设置表格标题的简短版本，对应LaTeX命令\caption[]{}里中括号的内容，简短标题通常用于图表目录（List of Tables）
#'     % label ; 相当于xtable()函数的label参数，kable()、kbl()函数的label默认从当前代码块的标签获取，同一个代码块中如果存在多个kable()/kbl()函数，生成的label内容之间不会进行区分，从而导致LaTeX警告。如果要关闭这种默认获取行为，可以设置label = NA
#'     % align ; 相当于xtable()函数的align参数，但是kable()、kbl()函数的align参数只控制数据框自身的列，不包括行名列，因此输入向量的长度等于数据框的列数。数值列的对齐方式默认为"r"，其他列的对齐方式默认为"l"。如果要控制行名列的对齐方式（一般默认为"l"，因为行名列一般为字符列），需要在kable()、kbl()函数之后使用column_spec(1,latex_column_spec = "r")命令。另外，kable()、kbl()函数的align参数可以输入所有对齐方式组成的单个字符串，比如"ccc"（再次注意，不包含行名列）
#'     %# vline ; 设置表格的纵向分隔线，设置booktabs = TRUE 时，默认不添加竖线，否则默认值为"|"
#'     % digits ; 相当于xtable()函数的digits参数，关于输入其中的向量的长度，参见align参数的注释
#'     % !display ; kable()、kbl()函数没有相当于xtable()函数的display参数，可以在format.args参数中设置list(scientific = TRUE)来使用科学记数法，但是这将应用到所有列，而无法像display参数那样控制每一列是否使用科学记数法
#'     % ===============================================================================
#'     % format ; 相当于print.xtable()方法的type参数，type只能取"latex"和"html"，但是format参数的可选值更多，除去"latex"、"html"之外，还可以选择"pipe"、"simple"来生成Markdown格式的表格，"pipe"用横线和竖线来分隔表格，"simple"用横线和空格来分隔表格
#'     %* !file ; kable()、kbl()函数没有相当于print.xtable()方法的file参数，可以使用write_lines()函数来实现类似的功能
#'     %* !append ; kable()、kbl()函数没有相当于print.xtable()方法的append参数，可以使用write_lines(append = TRUE)来实现类似的功能
#'     % ===============================================================================
#'     %* !floating ; kable()、kbl()函数没有相当于print.xtable()方法的floating参数，关于控制table浮动环境的出现与否，参见上文的caption参数的注释
#'     % table.env ; 相当于print.xtable()方法的floating.environment参数，默认值为"table"
#'     % position ; 相当于print.xtable()方法的table.placement参数，默认值为"t"
#'     % !caption.placement ; kable()、kbl()函数没有相当于print.xtable()方法的caption.placement参数，kable()、kbl()函数默认将caption放置在表格上方，print.xtable()方法默认将caption放置在表格下方
#'     % !caption.width ; kable()、kbl()函数没有相当于print.xtable()方法的caption.width参数
#'     % !latex.environments ; kable()、kbl()函数没有相当于print.xtable()方法的latex.environments参数
#'     %# centering ; 默认值为FALSE，当设置为TRUE时，相当于print.xtable()方法中设置latex.environments = "center"相同
#'     % tabular ; 相当于print.xtable()方法的tabular.environment参数
#'     %# longtable ; 默认值为FALSE，当设置为TRUE时，相当于print.xtable()方法中设置tabular.environment = "longtable"（同时显式设置floating = FALSE），也可以通过设置tabular = "longtable"来实现。如果同时设置longtable = TRUE和table.env = "table"，前者优先，后者不会发挥作用，不会生成table浮动环境
#'     % ===============================================================================
#'     %* !size ; kable()、kbl()函数没有相当于print.xtable()方法的size参数，可以使用kable_styling(font_size = numeric)来实现类似的功能，但是print.xtable()方法的size参数实际上可以设置任意LaTeX命令，而kable_styling()函数的font_size参数只能设置字体大小
#'     % !scalebox ; kable()、kbl()函数没有相当于print.xtable()方法的scalebox参数
#'     % !width ; kable()、kbl()函数没有相当于print.xtable()方法的width参数
#'     % ===============================================================================
#'     %* !hline.after ; kable()、kbl()函数没有相当于print.xtable()方法的hline.after参数，可以使用row_spec(row，hline.after = TRUE)来实现类似的功能
#'     % booktabs ; 相当于print.xtable()方法的booktabs参数，默认值为FALSE
#'     %# toprule ; 当设置booktabs = TRUE时，默认值为"\\toprule"，否则默认值为"\\hline"
#'     %# midrule ; 当设置booktabs = TRUE时，默认值为"\\midrule"，否则默认值为"\\hline"
#'     %# bottomrule ; 当设置booktabs = TRUE时，默认值为"\\bottomrule"，否则默认值为"\\hline"
#'     %* !add.to.row ; kable()、kbl()函数没有相当于print.xtable()方法的add.to.row参数，可以使用row_spec(row,extra_latex_after = "...")来实现类似的功能
#'     %# linesep ; 设置表格各行之间插入的LaTeX命令，当设置booktabs = TRUE时，默认值为c("","","","","\\addlinespace")，意为输出的LaTeX中每隔五行会插入一条"\\addlinespace"命令（额外间距），否则默认值为"\\hline"，意为每一行之间都会插入"\\hline"命令
#'     %* !only.contents ; kable()、kbl()函数没有相当于print.xtable()方法的only.contents参数
#'     % ===============================================================================
#'     %* !NA.string ; kable()、kbl()函数没有相当于print.xtable()方法的NA.string参数，可以通过设置全局选项options(knitr.kable.NA = "...")来实现类似的功能
#'     % escape ; 相当于print.xtable()方法的sanitize.text.function参数，默认值为TRUE
#'     % !sanitize.rownames.function ; kable()、kbl()函数没有相当于print.xtable()方法的sanitize.rownames.function参数
#'     % !sanitize.colnames.function ; kable()、kbl()函数没有相当于print.xtable()方法的sanitize.colnames.function参数
#'     % ===============================================================================
#'     % row.names ; 相当于print.xtable()方法的include.rownames参数，但是只有在行名列内容不是NULL或者1:nrow(x)时，才会保留行名列，而print.xtable()方法的include.rownames参数会默认保留行名列
#'     % col.names ; 相当于print.xtable()方法的include.colnames参数，但是include.colnames参数是一个逻辑值，只能控制是否输出列名行，而col.names参数是一个字符向量，可以用来替换列名内容，如果要达到类似include.colnames = FALSE的效果，可以设置col.names = NULL
#'     % !rotate.rownames ; kable()、kbl()函数没有相当于print.xtable()方法的rotate.rownames参数
#'     %* !rotate.colnames ; kable()、kbl()函数没有相当于print.xtable()方法的rotate.colnames参数，可以通过设置row_spec(0,angle = 90)来实现类似的功能
#'     % ===============================================================================
#'     % !math.style.negative ; kable()、kbl()函数没有相当于print.xtable()方法的math.style.negative参数
#'     % !math.style.exponents ; kable()、kbl()函数没有相当于print.xtable()方法的math.style.exponents参数
#'     % ===============================================================================
#'     % print.results ; kable()、kbl()函数没有相当于print.xtable()方法的print.results参数，如果想要得到字符向量，使用as.character()函数即可，kable()/kbl()函数原本输出的类型为"knitr_kable"
#'     % !comment ; kable()、kbl()函数没有相当于print.xtable()方法的comment参数
#'     % !timestamp ; kable()、kbl()函数没有相当于print.xtable()方法的timestamp参数
#'     % ===============================================================================
#'     %# valign ; 设置内部tabular环境相对于周围文本基线的垂直对齐方式，默认值为"t"（顶部对齐），还可以设置为"c"（居中对齐）、"b"（底部对齐）
#' % （3）kableExtra包提供了更多复杂的表格排版函数：
#'     % kable_styling()
#'     % column_spec()
#'     % add_header_above()
#'     % row_spec()
#'     % ===============================================================================
#'     % cell_spec()/text_spec()
#'     % footnote_marker_***()
#'     % linebreak()
#'     % ===============================================================================
#'     % spec_color()
#'     % spec_image()/spec_hist()/spec_boxplot()/spec_plot()/spec_pointrange()
#'     % spec_font_size()/spec_angle()
#'     % ===============================================================================
#'     % pack_rows()/group_rows()
#'     % collapse_rows()
#'     % footnote()
#'     % ===============================================================================
#'     % add_indent()
#'     % landscape()
#'     % ……
#' %rfr 具体的使用案例，可以参考kableExtra包的官方文档：https://haozhu233.github.io/kableExtra/awesome_table_in_pdf.pdf。
#' 
#' \newpage
#' 
#' \counters
#' 使用stargazer、Hmisc等包自动化生成表格的\LaTeX{}代码。
## ----echo = FALSE,results = "asis"--------------------------------------------
# stargazer：df
stargazer(
    df,
    summary = F, # 默认值为TRUE，输出统计描述表，设置为FALSE时，输出数据框的内容
    title = "Example with \\texttt{stargazer}",
    label = "tab:stargazer", # label参数默认值为""，且无法关闭
    table.placement = "htbp",
    header = F # 默认值为TRUE，设置为FALSE时，输出的LaTeX代码中不会包含在LaTeX代码开头输出的注释和时间戳，注释和时间戳无法分开控制
)

# Hmisc：df
latex(
    df,
    file = "", # 设置file = ""，表示将生成的LaTeX代码直接输出到控制台，而不是写入文件
    caption = "Example with \\texttt{Hmisc}",
    title = "", # 默认值为数据框变量名，将会输出在表格左上角的单元格内，设置为""，关闭该功能
    label = "tab:Hmisc", # title参数的值同时也是label参数的默认值，只要设置了caption参数的值，就一定会输出label命令，且无法关闭
    where = "htbp",
    booktabs = T
)

#' 
#' % （1）和主要用来输出LaTeX代码的xtable、knitr、kableExtra包相比，stargazer、Hmisc包的主要功能是进行统计描述、分析和报告生成，但是它们也带有输出LaTeX代码的命令。
#' % （2）stargazer包的stargazer()函数会在表格的最上方输出两条水平线（\hline），并且没有参数可以关闭这一功能，也没有参数可以控制输出的LaTeX代码使用booktabs宏包的水平线命令；Hmisc包的latex()函数存在first.hline.double参数，默认值为TRUE，在表格的最上方输出两条水平线，可以通过设置为FALSE关闭，还有booktabs参数，默认值为FALSE，设置为TRUE时，first.hline.double参数自动失效。
#' % （3）stargazer包的stargazer()函数和Hmisc包的latex()函数的label参数都无法关闭，stargazer()函数中label参数的默认值为""，latex()函数中label参数的默认值为title参数的值。如果不设置stargazer()函数的label参数，或者如果将latex()函数的title参数设置为""，又不另外设置label参数的值，这两种情况都会导致输出的LaTeX代码中存在"\label{}"命令，这会导致编译警告：Warning: LaTeX Warning: Label `' multiply defined.
#' % （4）Hmisc包的latex()命令和其他一系列配套命令是基于早期的.R -> .tex -> .dvi -> .ps自动化工具链设计的，因此会涉及dvi、dvips、yap、Ghostview等概念，目前这一套流程已经被更简单的.R -> .tex -> .pdf流程所取代，可以通过以下全局选项来配置流程：
#'     % options(latexcmd = "xelatex") % 设置LaTeX编译器为xelatex
#'     % options(dviExtension = "pdf") % 设置输出文件的扩展名为.pdf
#'     % options(xdvicmd = "C:/Users/11510/AppData/Local/SumatraPDF/SumatraPDF.exe") % 设置查看输出文件的程序为SumatraPDF
#' %# 结论：如果要将R中的数据框转换为LaTeX代码，xtable、knitr、kableExtra包是首选，stargazer、Hmisc包不推荐使用，绝大多数情况下，使用knitr/kableExtra包即可，xtable包可以弥补一些knitr/kableExtra包无法实现的功能，比如前文kable()、kbl()函数的常用参数中用"!"标出的部分。
#' 
#' \newpage
#' 
#' \stepcounter{Counter}
#' \counters
#' 用knit\_child()函数将.Rnw子文档嵌入.Rnw主文档中，嵌入的方式有两种：
#' 通过代码块中的child选项<<child = ``...''>>嵌入。
## ----echo = FALSE,results = "asis",child = "./Child/test_child1.Rnw"----------

#' 子文档路径：\textit{``./Child/test\_child1.Rnw''}
#' 
## ----echo = FALSE,results = "asis"--------------------------------------------
kbl(
    df,
    format = "latex",
    caption = "Example with \\texttt{kableExtra} in the child1 document",
    label = NA,
    position = "htbp",
    booktabs = T
)


#' 
#' \newpage
#' 
#' \counters
#' 通过在代码块中使用cat(knit\_child(``...''))命令嵌入。
## ----echo = FALSE,results = "asis",message = FALSE----------------------------
old_wd <- getwd()
cat(knit_child("./Child/test_child2.Rnw"))
setwd(old_wd)

#' 
#' %* （1）两种方式输入的.Rnw子文档的相对路径都是以.Rnw主文档所在路径为基准。
#' %* （2）第二种方式中，knit_child()函数会将代码块的工作路径从.Rnw主文档所在路径切换到opts_knit参数选项中的output.dir参数指定的路径，默认值为.R文件当前的工作路径，如果.Rnw主文档和子文档没有.R文件当前的工作路径下（比如此处存放在这一路径的下一层Rnw文件夹下），需要提前将原来的工作路径存储起来，在执行knit_child()函数后再将工作路径切换回原来的工作路径，否则使用knit()、knit2pdf()、rnw2pdf()等函数生成.tex文件时会产生警告：
#'     %* Warning messages:
#'     %* 1: In in_dir(input_dir(), expr) :
#'     %*   You changed the working directory to C:/Users/11510/OneDrive/（▲）Yuanhao_github/（▲）Yuanhao_R/专题研究/R2LaTeX (probably via setwd()). It will be restored to C:/Users/11510/OneDrive/（▲）Yuanhao_github/（▲）Yuanhao_R/专题研究/R2LaTeX/Rnw. See the Note section in ?knitr::knit
#' % （3.1）第二种方式中，knit_child()函数会产生消息：
#'     % processing file: ./Rnw/./Child/test_child2.Rnw
#' % 可以通过设置代码块选项message = FALSE来关闭该消息。
#' % （3.2）第二种方式中，knitr包会输出进度信息:
#'     % 1/2 2/2 [unnamed-chunk-31]
#' % 可以通过设置全局选项opts_knit$set(progress = FALSE)来关闭该进度信息（见文件"R2LaTeX.R"）。
#' %# （4）结论：如果要在.Rnw主文档中嵌入.Rnw子文档，通过代码块的child选项嵌入的方式更加方便。
#' 
#' \newpage
#' 
#' \textcite{Aikio2007EtymologicalNativizationLoanwords}
#' 
#' \printbibliography
#' 
#' \end{document}
