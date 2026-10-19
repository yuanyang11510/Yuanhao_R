library(tidyverse)
# 以下部分内容获得了ChatGPT的帮助

# 构造第一个数据框
tbl1.1 <- tibble(A = 1:3,B = 1:3)
tbl2.1 <- tibble(A = 1:3,B = 3:1)
tbl1.1
tbl2.1

tbl_join1 <- full_join(tbl1.1,tbl2.1,by = "A")
tbl_join1

# 如果需要比较B.x列和B.y列是否相同，可以直接进行比较：
tbl_join1 %>% mutate(B_equal = B.x == B.y)

# 但是这种做法在列名数量很多，或者不确定时，将不再适用，此时应该使用更一般化的方法
# 构造第二个数据框
tbl2.1 <- tibble(A = 1:3,B = 1:3,C = c(4,5,6))
tbl2.2 <- tibble(A = 1:3,B = 3:1,C = c(4,6,5))
tbl2.1
tbl2.2

tbl_join2 <- full_join(tbl2.1,tbl2.2,by = "A")
tbl_join2

# 如果直接比较：
tbl_join2 %>% mutate(B_equal = B.x == B.y,C_equal = C.x == C.y)

# 如果用更一般化的方法：
# 一种巧妙的做法是先转换为长表格，按照序号（A列）和分类单元（B、C）分行，将不同分类单元的、同一后缀的列合并到同一列中，然后直接比较不同后缀的列，得到结果，再转换回宽表格即可
tbl_join2 %>% 
    pivot_longer(
        cols = ends_with(c(".x",".y")),
        names_to = c("NAME",".value"),
        names_sep = "\\.",
        cols_vary = "slowest"
    ) %>% 
    mutate(equal = x == y) %>% 
    pivot_wider(
        names_from = NAME,
        values_from = c(x,y,equal),
        names_glue = "{NAME}_{.value}"
    )


    



