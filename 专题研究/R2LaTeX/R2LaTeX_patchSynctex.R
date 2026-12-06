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
    tinytex.output_dir = "./output_patchSynctex", # 路径设置一：将.synctex.gz文件输出到output_patchSynctex文件夹下
    tinytex.engine = "xelatex",
    tinytex.bib_engine = "biber",
    tinytex.engine_args = c(
        "-synctex=1",
        "\"--output-directory=./output_patchSynctex\"" 
    )
    # tinytex.clean = FALSE
)

## knitr包
knit(
    "./Rnw/test3.Rnw",
    "./tex_knit_3/knit_3.tex" # 路径设置二：将.tex文件输出到tex_knit_3文件夹下（此处重命名了.tex文件，后续patchSynctex()函数就需要专门设置syncfile路径）
)

## tinytex包
latexmk(
    "./tex_knit_3/knit_3.tex",
    pdf_file = "./pdf_patchSynctex/patchSynctex.pdf", # 路径设置三：将.pdf文件输出到pdf_patchSynctex文件夹下（实际上不应该重命名.pdf文件）
)

## patchSynctex包
# 使用patchSynctex()函数改写（patch）.synctex.gz文件，使其中存储的.tex和.pdf之间的同步跳转关系变为.Rnw和.pdf之间的同步跳转关系
patchSynctex(
    nwfile = "./tex_knit_3/knit_3", # 控制-concordance.tex文件的读取路径
    syncfile = "./output_patchSynctex/knit_3" # 控制.synctex.gz文件的读取路径
)

## 下面讨论使用patchSynctex()函数时的路径问题。
# （1）nwfile参数控制-concordance.tex文件的读取路径，syncfile参数控制.synctex.gz文件的读取路径，两者都不能加上后缀名，否则会报错。
# （2）knit()函数的output参数控制.tex文件的输出路径和名称，.tex文件的名称决定了-concordance.tex文件的名称，latexmk()函数的pdf_file参数只能控制.pdf文件的输出路径和名称，.synctex.gz文件的名称始终和file参数中的.tex文件同名，因此.tex、-concordance.tex、.synctex.gz和.pdf文件的名称必然始终相同，因此patchSynctex()函数的nwfile参数和syncfile参数中的文件名也必然相同。
# （3）如果没有设置syncfile参数，patchSynctex()函数会默认从-concordance.tex文件中读取.Rnw文件的路径，再将.Rnw扩展名替换为.synctex.gz，从而推断出.synctex.gz文件的路径，这就要求：
    # （a）tinytex.output_dir参数应该设置为.Rnw文件所在的路径。
    # （b）.synctex.gz文件应该和.Rnw文件同名，这要求knit()函数的output参数不能在input参数的基础上重命名.tex文件。
# （4）即使按照上述要求正确设置了各项路径，也只能保证patchSynctex()函数正常运行，但不一定能够保证.pdf和.Rnw之间的同步跳转功能正常运行，这是因为还有以下几点因素会影响同步跳转功能的正常运行：
    # （a）.pdf文件应该和.synctex.gz文件输出在同一路径下，否则同步跳转功能无法生效，这要求latexmk()函数的pdf_file参数和tinytex.output_dir参数应该设置为相同的路径。
    #* 目前从.Rnw文件跳转到.pdf文件的功能在许多IDE中还不够完善，以VS Code为例，从.Rnw文件跳转到.pdf文件的功能还没有设置专门的快捷键，如果将语言从Sweave切换到LaTeX，虽然可以使用快捷键，但是跳转到的位置不够准确，这种功能的不完善导致了.Rnw文件和.synctex.gz文件目前可以不输出在同一路径下，因为即使输出在同一路径下也无法很好地实现同步跳转功能。
    # （b）.pdf文件应该和.synctex.gz文件同名，否则同步跳转功能无法生效，这要求latexmk()函数的pdf_file参数不能在file参数的基础上重命名.pdf文件。
# （5）经过以上讨论，最简便的做法是：将tinytex.output_dir参数、knit()函数的output参数和latexmk()函数的pdf_file参数都设置为.Rnw文件所在的路径，且不要重命名.tex和.pdf文件，这样可以保证.Rnw、.tex、-concordance.tex、.synctex.gz和.pdf文件都在同一路径下，且文件名相同，这样，patchSynctex()函数就可以只设置nwfile参数，且同样设置为.Rnw文件所在的路径（不加扩展名）。这种简便做法的代码，见文件"patchSynctex.R"。
