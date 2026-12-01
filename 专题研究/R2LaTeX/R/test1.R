## ----setup,include=FALSE------------------------------------------------------
# 以下全局设置的代码块选项参数都取默认值，只是为了演示如何设置全局默认值。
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


## -----------------------------------------------------------------------------
mean(x)


## ----results = "markup"-------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")


## ----results = "asis"---------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")


## ----results = "hide"---------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")


## ----results = "hold"---------------------------------------------------------
1 + 1
rep("a",3)
print("\textbf{Hello}")
cat("\\textbf{Hello}\n")


## ----plot-example,fig.show = "asis",fig.width=6,fig.height=4------------------
getwd()
plot(1:10)


## -----------------------------------------------------------------------------
data("mtcars",envir = environment())
df <- mtcars[1:3, 1:6]
df1 <- read_xlsx("../Xlsx/test.xlsx",sheet = 1)
df2 <- read_xlsx("../Xlsx/test.xlsx",sheet = 2)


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


## ----echo = FALSE,results = "asis",child = "./Child/test_child1.Rnw"----------

## ----echo = FALSE,results = "asis"--------------------------------------------
kbl(
    df,
    format = "latex",
    caption = "Example with \\texttt{kableExtra} in the child1 document",
    label = NA,
    position = "htbp",
    booktabs = T
)



## ----echo = FALSE,results = "asis",message = FALSE----------------------------
opts_knit$set(progress = FALSE)
old_wd <- getwd()
cat(knit_child("./Child/test_child2.Rnw"))
setwd(old_wd)

