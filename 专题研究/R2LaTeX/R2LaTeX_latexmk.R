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
    tinytex.output_dir = "./output_latexmk", # 控制.synctex.gz以及其他中间文件的输出路径
    tinytex.engine = "xelatex", # 还可以选择"pdflatex"、"lualatex"、"latex"、"tectonic"
    tinytex.bib_engine = "biber", # 还可以选择"bibtex"
    tinytex.engine_args = c(
        "-synctex=1", # 生成.synctex.gz文件，便于在.tex和.pdf文件之间跳转定位
        "\"--output-directory=./output_latexmk\"" # 和tinytex.output_dir参数配合使用，格式为"\"--output-directory=***\""，如果不设置这一项，运行编译函数时会产生报错：When you set the global option 'tinytex.output_dir', the argument 'engine_args' must contain this value: "\"--output-directory=./output_rnw2pdf\""
    )
    # tinytex.clean = FALSE
)

## tinytex包
# 在涉及参考文献、索引等需要多次编译的情况下，使用latexmk()进行编译，但仍然需要先用knit()生成.tex文件
knit("./Rnw/test1.Rnw","./tex_knit_2/knit_2.tex")
latexmk(
    "./tex_knit_2/knit_2.tex",
    # pdf_file = "./pdf_latexmk/latexmk.pdf" # 如果设置了tinytex.output_dir参数，pdf_file参数的设置会失效，详情见文件"R2LaTeX_rnw2pdf.R"中关于latexmk()函数的注释
)

# 以下三条命令等同于latexmk(file = ***,engine = ***,emulation = TRUE)
# pdflatex("./Tex/test1.tex")
# xelatex("./Tex/test1.tex")
# lualatex("./Tex/test1.tex")

