source("complete.R")
source("corr.R")
# 加载函数定义
source("pollutantmean.R")

cr <- corr("specdata", 2000)                
n <- length(cr)                
cr <- corr("specdata", 1000)                
cr <- sort(cr)
print(c(n, round(cr, 4)))