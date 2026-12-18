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
    tinytex.output_dir = "./patchSynctex", # 路径设置一：将.synctex.gz文件输出到test4.Rnw文件所在路径下
    tinytex.engine = "xelatex",
    tinytex.bib_engine = "biber",
    tinytex.engine_args = c(
        "-synctex=1",
        "\"--output-directory=./patchSynctex\"" 
    )
    # tinytex.clean = FALSE
)

## knitr包
knit(
    input = "./patchSynctex/test4.Rnw",
    output = "./patchSynctex/test4.tex" # 路径设置二：将.tex文件输出到test4.Rnw文件所在路径下，并且不重命名.tex文件
)

## tinytex包
latexmk(
    file = "./patchSynctex/test4.tex",
    pdf_file = "./patchSynctex/test4.pdf", # 路径设置三：将.pdf文件输出到test4.Rnw文件所在路径下，并且不重命名.pdf文件
)

## patchSynctex包
# 关于使用patchSynctex()函数时的路径问题，见文件"R2LaTeX_patchSynctex.R"中的注释。
patchSynctex(
    nwfile = "./patchSynctex/test4", # 控制-concordance.tex文件的读取路径
    # syncfile = "./patchSynctex/test4" # 控制.synctex.gz文件的读取路径，此处可以省略
)
