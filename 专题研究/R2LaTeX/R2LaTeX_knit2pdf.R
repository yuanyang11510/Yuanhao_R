# 工作路径设置在文件夹"R2LaTeX"一级
library(tidyverse)
library(knitr)
library(tinytex)
library(patchSynctex)

# opts_knit$set(
#     progress = FALSE,
#     concordance = TRUE
# )

options(
    # opts_knit的参数，等同于opts_knit$set(...)
    knitr.package.progress = FALSE, # 见文件"test1.Rnw"中关于子文档嵌入的注释
    knitr.package.concordance = TRUE, # 生成-concordance.tex文件

    # latexmk()的参数
    tinytex.output_dir = "../output_knit2pdf", # .synctex.gz以及其他中间文件的输出路径，会影响到knit2pdf()函数，注意即使设置tinytex.clean = FALSE（默认值），也无法删除.log文件
    #* 通过tinytex.output_dir参数设置的相对路径需要以编译时的工作路径为基准，文件"R2LaTeX_rnw2pdf.R"中使用的编译命令为rnw2pdf()函数，文件"R2LaTeX_latexmk.R"中使用的编译命令为latexmk()函数，这两个编译命令都不会使工作路径发生变化，本文件中使用的编译命令为knit2pdf()函数，并且通过output参数设置了不同于当前工作路径的.tex文件的输出路径，作为临时工作路径，因此本文件和前两个文件中通过tinytex.output_dir参数设置的相对路径的基准不同。
    tinytex.engine = "xelatex",  # 还可以选择"pdflatex"、"lualatex"、"latex"、"tectonic"，会影响到knit2pdf()函数
    tinytex.bib_engine = "biber", # 还可以选择"bibtex"，会影响到knit2pdf()函数
    tinytex.engine_args = c(
        "-synctex=1",  # 生成.synctex.gz文件，便于在.tex和.pdf文件之间跳转定位，会影响到knit2pdf()函数
        "\"--output-directory=../output_knit2pdf\""  # 和tinytex.output_dir参数配合使用，格式为"\"--output-directory=***\""，如果不设置这一项，运行编译函数时会产生报错：When you set the global option 'tinytex.output_dir', the argument 'engine_args' must contain this value: "\"--output-directory=./output_rnw2pdf\""
    )
    # tinytex.clean = FALSE # 会影响到knit2pdf()函数
)

## knitr包
# 同时生成.tex和.pdf
knit2pdf(
    "./Rnw/test2.Rnw",
    "./pdf_knit2pdf/knit2pdf.tex", # .tex、-concordance.tex和.pdf文件的输出路径，输出路径中扩展名需要设置为.tex，不受tinytex.output_dir参数的影响
    # compiler = "xelatex", # 默认使用pdflatex编译，会受到tinytex.engine参数的影响
)

