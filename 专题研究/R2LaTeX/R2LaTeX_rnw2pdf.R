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
    knitr.package.concordance = TRUE, # 生成-concordance.tex文件，会伴随.tex和.R文件一起生成

    # latexmk()的参数
    tinytex.output_dir = "./output_rnw2pdf", # 控制.synctex.gz以及其他中间文件的输出路径，会影响到rnw2pdf()函数
    tinytex.engine = "xelatex", # 还可以选择"pdflatex"、"lualatex"、"latex"、"tectonic"，会影响到rnw2pdf()函数
    tinytex.bib_engine = "biber", # 还可以选择"bibtex"，会影响到rnw2pdf()函数
    tinytex.engine_args = c(
        "-synctex=1", # 生成.synctex.gz文件，便于在.tex和.pdf文件之间跳转定位，会影响到rnw2pdf()函数
        "\"--output-directory=./output_rnw2pdf\"" # 和tinytex.output_dir参数配合使用，格式为"\"--output-directory=***\""，如果不设置这一项，运行编译函数时会产生报错：When you set the global option 'tinytex.output_dir', the argument 'engine_args' must contain this value: "\"--output-directory=./output_rnw2pdf\""
    )
    # tinytex.clean = FALSE # 无法影响到rnw2pdf()函数，rnw2pdf()函数有自己的clean参数
)

# 下面讨论.Rnw -> .tex -> .pdf流程中的路径问题。
# （1）.Rnw文件的代码块的工作路径
#* 可以通过在.Rnw文件的代码块中运行getwd()函数获得，默认值为相应.Rnw文件所在路径，当代码块中的R命令需要使用相对路径时（比如通过read_csv()函数读取.csv文件、将.Rnw子文档嵌入.Rnw主文档中），.Rnw文件所在路径是这些相对路径的基准，因此不同层级的.Rnw文件的代码块中，引用同一文件的的相对路径将会不同。

# （2）当前的工作路径
# 可以通过在.R文件中运行getwd()函数获得。
# （2.1）.Rnw文件中的代码块生成的图片默认输出到该路径下的figure文件夹中，见文件"test1.Rnw"中plot-example代码块的注释。
# （2.2）knit()函数、knit2pdf()函数、rnw2pdf()函数和latexmk()函数的输出路径参数都以当前的工作路径作为基准。

# （3）编译时的工作路径
#* （3.1）运行rnw2pdf()函数和latexmk()函数时，工作路径保持不变，而运行knit2pdf()函数时，函数会临时将工作路径切换到生成的.tex文件所在的路径下。
#* （3.2）.Rnw文件中LaTeX代码部分的\graphicspath{}、\addbibresource{}等命令中的相对路径都以编译时的工作路径为基准。
    # 关于\graphicspath{}命令中相对路径的设置，见文件"test1.Rnw"中plot-example代码块的注释。
    # 关于\addbibresource{}命令中相对路径的设置，见文件"test2.Rnw"中\addbibresource{}命令的注释。
#* （3.3）、tinytex.output_dir参数中的相对路径以编译时的工作路径为基准。
    # 关于tinytex.output_dir参数中相对路径的设置，见文件"R2LaTeX_knit2pdf.R"中tinytex.output_dir参数的注释。

# （4）每个函数的输出路径参数
# knit()函数、knit2pdf()函数、rnw2pdf()函数有输出路径参数output，latexmk()函数有输出路径参数pdf_file，可以用格式化的数据罗列如下：
# （4.1）knit()函数
# 输出路径参数：output
# 输出路径参数默认值：当前工作路径，也是设置基准
# 输出路径参数控制的文件：.tex、-concordance.tex
# 剩余文件：无
# 剩余文件是否由tinytex.output_dir参数控制：-
# tinytex.output_dir参数默认值以及基准：-
# 备注：无

# （4.2）knit2pdf()函数
# 输出路径参数：output
#* 输出路径参数默认值：当前工作路径，也是设置基准
# 输出路径参数控制的文件：.tex、-concordance.tex、.pdf
# 剩余文件：.synctex.gz以及其他中间文件
# 剩余文件是否由tinytex.output_dir参数控制：是
#* tinytex.output_dir参数默认值：编译时的工作路径，此处即output参数设置的路径，也是设置基准
# 备注1：-concordance.tex文件的名称始终和.tex文件的名称一致，.tex文件的名称又始终和.Rnw文件的名称一致，knit2pdf()函数可以通过output参数控制生成的.tex文件的名称，因此如果通过output参数重命名了.tex文件，生成的-concordance.tex文件的名称将与.tex文件的名称相同，与.Rnw文件的名称不同。
# 备注2：knit2pdf()函数在编译时不会隐藏警告，一般会生成.log文件，即使通过tinytex.clean参数设置为FALSE（默认值），也无法删除.log文件。
#* 备注3：output参数中路径的设置基准是当前的工作路径，而output参数设置的路径又将成为LaTeX代码部分的相对路径和tinytex.output_dir参数中相对路径的设置基准，因此在后两类相对路径的设置上会增加额外的负担，这种做法不推荐使用。

# （4.3）rnw2pdf()函数
# 输出路径参数：output
#* 输出路径参数默认值：input参数指定的.Rnw文件所在路径，但是设置基准是当前的工作路径
# 输出路径参数控制的文件：.pdf
# 剩余文件1：.tex、-concordance.tex
# 剩余文件2：.synctex.gz以及其他中间文件
# 剩余文件是否由tinytex.output_dir参数控制：剩余文件1否（见备注1），剩余文件2是
#* tinytex.output_dir参数默认值：编译时的工作路径，此处即当前的工作路径，也是设置基准
# 备注1：-concordance.tex文件的名称始终和.tex文件的名称一致，.tex文件的名称又始终和.Rnw文件的名称一致，而rnw2pdf()函数无法通过参数控制生成的.tex文件的名称，因此即使通过output参数重命名了.pdf文件，生成的-concordance.tex文件的名称也与.Rnw文件相同，与.pdf文件的名称不同。
# 备注2：rnw2pdf()函数在编译时会隐藏警告，一般不会生成.log文件。
#* 备注3：无法通过参数控制.tex和-concordance.tex文件的输出路径，这两个文件始终会在当前工作路径下生成，rnw2pdf()函数还会默认删除.tex文件，这样就难以实现SyncTeX在.tex和.pdf文件之间的同步定位功能，如果设置clean = FALSE来保留.tex文件，又会同时保留其他中间文件。除此之外，由于无法通过参数控制.tex文件的输出路径，因此如果想要将.tex、.pdf、.synctex.gz三者输出到同一路径下，就必须为了.tex文件迁就后两者，将output参数和tinytex.output_dir参数设置为当前的工作路径（对于后者这是默认值），这可能使得输出结果不够优美，这种做法不推荐使用。

# （4.4）latexmk()函数
# 输出路径参数：pdf_file
#* 默认值：input参数指定的.tex文件所在路径，但是设置基准是当前的工作路径
# 输出路径参数控制的文件：.pdf
# 剩余文件：.synctex.gz以及其他中间文件
# 剩余文件是否由tinytex.output_dir参数控制：是
#* tinytex.output_dir参数默认值：编译时的工作路径，此处即当前的工作路径，也是设置基准
# 备注1：latexmk()函数在编译时不会隐藏警告，一般会生成.log文件，即使通过tinytex.clean参数设置为FALSE（默认值），也无法删除.log文件。
# 备注2：如果设置了tinytex.output_dir参数，pdf_file参数的设置会失效，而且在运行latexmk()函数时会出现“假报错”现象："Error: LaTeX failed to compile ***.tex"，实际上编译已经成功，只是输出的目录不在pdf_file参数设置的路径下，而是在input参数指定的.tex文件所在路径下（即默认值），因此如果设置了tinytex.output_dir参数，就应该避免设置pdf_file参数。
#* 备注3：需要和knit()函数搭配使用，先用knit()函数生成.tex文件和-concordance.tex文件，再用latexmk()函数对.tex文件进行编译，生成.pdf、.synctex.gz以及其他中间文件。knit()函数通过output参数控制.tex和-concordance.tex文件的输出路径，latexmk()函数通过pdf_file参数控制.pdf文件的输出路径（会因为设置tinytex.output_dir参数而失效），通过tinytex.output_dir参数控制.synctex.gz和其他中间文件的输出路径，三者都以当前的工作路径为基准，因此可以通过将knit()函数的output参数和tinytex包的tinytex.output_dir参数设置为相同的值，从而将所有文件输出到同一路径下，是最推荐的编译方式。

## knitr包
# 仅生成.tex
knit(
    "./Rnw/test1.Rnw",
    "./tex_knit_1/knit_1.tex" # .tex和-concordance.tex文件的输出路径，输出路径中扩展名需要设置为.tex
)

# 仅生成.pdf
rnw2pdf(
    "./Rnw/test1.Rnw",
    "./pdf_rnw2pdf/rnw2pdf.pdf", # .pdf文件的输出路径，输出路径中扩展名需要设置为.pdf，不受tinytex.output_dir参数的影响
    # compiler = "xelatex", # 默认使用xelatex编译，会受到tinytex.engine参数的影响
    # clean = FALSE # 单独控制是否删除中间文件，不受tinytex.clean参数的影响
)

# 从.Rnw文件中提取R代码
purl("./Rnw/test1.Rnw","./r_purl/doc_1.R",documentation = 1) # 默认值，保留R代码+代码块信息
purl("./Rnw/test1.Rnw","./r_purl/doc_0.R",documentation = 0) # 仅保留R代码
purl("./Rnw/test1.Rnw","./r_purl/doc_2.R",documentation = 2) # 保留R代码+代码块信息+.Rnw文件中的其他文字内容

