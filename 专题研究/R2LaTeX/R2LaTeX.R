# 工作路径设置在文件夹"R2LaTeX"一级
library(tidyverse)
library(knitr)
library(tinytex)

# latexmk()的engine、bib_engine和engine_args参数可以通过全局选项进行设置，这部分设置也会影响到knitr包和kableExtra包的命令
options(
    tinytex.output_dir = "./PDF", # 设置输出目录
    tinytex.engine = "xelatex", # 还可以选择"pdflatex"、"lualatex"、"latex"、"tectonic"
    tinytex.bib_engine = "biber", # 还可以选择"bibtex
    tinytex.engine_args = c(
        "-synctex=1", # 生成.synctex.gz文件，便于在.tex和.pdf文件之间跳转定位
        "\"--output-directory=./PDF\"" # 和tinytex.output_dir参数配合使用
    )
)

## rnw2pdf()、latexmk()函数默认会将生成的.tex文件以及其他中间文件放置在.R文件所在的路径下，如果将.pdf文件输出到另一个路径，就会导致.synctex.gz文件和.pdf文件不在一个路径下，从而使得SyncTeX的同步定位功能失效。
## 可以通过设置参数tinytex.output_dir = ***来指定输出目录，从而将.synctex.gz文件输出到和.pdf文件相同的路径下，不过同时需要在tinytex.engine_args参数中添加"\"--output-directory=***\""选项。
## 在进行这两项设置后，latexmk()函数中的pdf_file参数不能再进行设置，否则会产生“假报错”："Error: LaTeX failed to compile ***.tex"，实际上编译已经成功，SyncTeX功能正常生效。
## 结论：knit2pdf()虽然可以在同一个路径下生成.tex和.pdf文件，但是需要考虑额外的路径设置问题，因此还是建议通过设置tinytex.output_dir参数并结合knit()、latexmk()函数在同一路径下生成.tex和.pdf文件，在这种做法中，.R文件和.Rnw文件中LaTeX代码的部分中的相对路径都以.R文件中getwd()返回的路径为基准，.Rnw文件中代码块中的相对路径则以每个.Rnw文件所在的路径为基准。

# 见文件"test1.Rnw"中关于子文档嵌入的注释
opts_knit$set(progress = FALSE)

## knitr包
# 仅生成.tex
knit("./Rnw/test1_1.Rnw","./Tex/test1.tex")

# 同时生成.tex和.pdf，输出路径中扩展名需要设置为.tex
## 关于\addbibresource{}命令的相对路径设置，见文件"test1_2.Rnw"中该命令的注释
knit2pdf("./Rnw/test1_2.Rnw","./Tex/test2.tex")

# 仅生成.pdf，输出路径中扩展名需要设置为.pdf，默认使用xelatex编译
rnw2pdf("./Rnw/test1_1.Rnw","./PDF/test3.pdf")

# 从.Rnw文件中提取R代码
purl("./Rnw/test1_1.Rnw","./R/test1.R",documentation = 1) # 默认值，保留R代码+代码块信息
purl("./Rnw/test1_2.Rnw","./R/test2.R",documentation = 0) # 仅保留R代码
purl("./Rnw/test1_1.Rnw","./R/test3.R",documentation = 2) # 保留R代码+代码块信息+.Rnw文件中的其他文字内容

## tinytex包
# 在涉及参考文献、索引等需要多次编译的情况下，使用latexmk()进行编译，但仍然需要先用knit()生成.tex文件
knit("./Rnw/test2.Rnw","./PDF/test4.tex")
latexmk("./PDF/test4.tex") # 由于已经进行了全局选项设置，因此此处engine、bib_engine和engine_args参数的设置可以省略，pdf_file参数不能再进行设置，否则会产生“假报错”

# 以下三条命令等同于latexmk(file = ***,engine = ***,emulation = TRUE)
# pdflatex("./Tex/test1.tex")
# xelatex("./Tex/test1.tex")
# lualatex("./Tex/test1.tex")


