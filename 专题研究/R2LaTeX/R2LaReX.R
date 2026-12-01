library(tidyverse)
library(knitr)
library(tinytex)

# latexmk()的engine参数和bib_engine参数可以通过全局选项进行设置
options(
    tinytex.engine = "xelatex", # 还可以选择"pdflatex"、"lualatex"、"latex"、"tectonic"
    tinytex.bib_engine = "biber" # 还可以选择"bibtex
)

## knitr包
# 仅生成.tex
knit("./Rnw/test1.Rnw","./Tex/test1.tex")
# 同时生成.tex和.pdf，输出路径中扩展名需要设置为.tex
knit2pdf("./Rnw/test1.Rnw","./Tex/test2.tex",compiler = "xelatex")
# 仅生成.pdf，输出路径中扩展名需要设置为.pdf，默认使用xelatex编译
rnw2pdf("./Rnw/test1.Rnw","./PDF/test3.pdf",compiler = "xelatex")

# 从.Rnw文件中提取R代码
purl("./Rnw/test1.Rnw","./R/test1.R",documentation = 1) # 默认值，保留R代码+代码块信息
purl("./Rnw/test1.Rnw","./R/test2.R",documentation = 0) # 仅保留R代码
purl("./Rnw/test1.Rnw","./R/test3.R",documentation = 2) # 保留R代码+代码块信息+.Rnw文件中的其他文字内容

## tinytex包
# 在涉及参考文献、索引等需要多次编译的情况下，使用latexmk()进行编译，但仍然需要先用knit()生成.tex文件
knit("./Rnw/test2.Rnw","./Tex/test4.tex")
latexmk("./Tex/test4.tex",pdf_file = "./PDF/test4.pdf",engine = "xelatex",bib_engine = "biber") # 由于已经进行了全局选项设置，因此此处engine和bib_engine参数的设置可以省略

# 以下三条命令等同于latexmk(file = ***,engine = ***,emulation = TRUE)
# pdflatex("./Tex/test1.tex")
# xelatex("./Tex/test1.tex")
# lualatex("./Tex/test1.tex")


