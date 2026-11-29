library(knitr)

# 仅生成.tex
knit("./Rnw/test.Rnw","./Tex/test1.tex")
# 同时生成.tex和.pdf，输出路径中扩展名需要设置为.tex
knit2pdf("./Rnw/test.Rnw","./Tex/test2.tex",compiler = "xelatex")
# 仅生成.pdf，输出路径中扩展名需要设置为.pdf，默认使用xelatex编译
rnw2pdf("./Rnw/test.Rnw","./Tex/test3.pdf",compiler = "xelatex")

# 从.Rnw文件中提取R代码
purl("./Rnw/test.Rnw","./R/test1.R",documentation = 1) # 默认值，保留R代码+代码块信息
purl("./Rnw/test.Rnw","./R/test2.R",documentation = 0) # 仅保留R代码
purl("./Rnw/test.Rnw","./R/test3.R",documentation = 2) # 保留R代码+代码块信息+.Rnw文件中的其他文字内容
