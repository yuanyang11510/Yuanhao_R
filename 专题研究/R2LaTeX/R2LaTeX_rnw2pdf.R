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
    knitr.package.progress = FALSE,
    knitr.package.concordance = TRUE,

    # latexmk()的参数
    tinytex.output_dir = "./output_rnw2pdf", # 会影响到rnw2pdf()函数
    tinytex.engine = "xelatex", # 会影响到rnw2pdf()函数
    tinytex.bib_engine = "biber", # 会影响到rnw2pdf()函数
    tinytex.engine_args = c(
        "-synctex=1", # 会影响到rnw2pdf()函数
        "\"--output-directory=./output_rnw2pdf\""
    )
    # tinytex.clean = FALSE # 无法影响到rnw2pdf()函数，rnw2pdf()函数有自己的clean参数
)

## knitr包
# 仅生成.tex
knit(
    input = "./Rnw/test1.Rnw",
    output = "./tex_knit_1/knit_1.tex" # .tex和-concordance.tex文件的输出路径，输出路径中扩展名需要设置为.tex
)

# 仅生成.pdf
rnw2pdf(
    input = "./Rnw/test1.Rnw",
    output = "./pdf_rnw2pdf/rnw2pdf.pdf", # .pdf文件的输出路径，输出路径中扩展名需要设置为.pdf，不受tinytex.output_dir参数的影响
    #* .tex和-concordance.tex文件始终输出到当前的工作路径下，无法通过参数控制。
    # compiler = "xelatex", # 默认使用xelatex编译，会受到tinytex.engine参数的影响
    # clean = FALSE # 控制是否删除中间文件，不受tinytex.clean参数的影响
)

# 从.Rnw文件中提取R代码
purl(input = "./Rnw/test1.Rnw",output = "./r_purl/doc_1.R",documentation = 1) # 默认值，保留R代码+代码块信息
purl(input = "./Rnw/test1.Rnw",output = "./r_purl/doc_0.R",documentation = 0) # 仅保留R代码
purl(input = "./Rnw/test1.Rnw",output = "./r_purl/doc_2.R",documentation = 2) # 保留R代码+代码块信息+.Rnw文件中的其他文字内容

