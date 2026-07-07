complete <- function(directory, id = 1:332) {
  ## 初始化结果数据框
  result <- data.frame(id = integer(), nobs = integer())
  
  ## 遍历所有指定的监测器 ID
  for (i in id) {
    ## 构造文件名
    filename <- sprintf("%03d.csv", i)
    filepath <- file.path(directory, filename)
    
    ## 读取 CSV 文件
    data <- read.csv(filepath)
    
    ## 计算完全观测案例数（硫酸盐和硝酸盐都不为 NA 的行数）
    complete_cases <- complete.cases(data)
    nobs <- sum(complete_cases)
    
    ## 将结果添加到数据框
    result <- rbind(result, data.frame(id = i, nobs = nobs))
  }
  
  ## 返回结果数据框
  result
}