corr <- function(directory, threshold = 0) {
  ## 初始化相关性向量
  correlations <- numeric()
  
  ## 遍历所有 332 个监测器
  for (i in 1:332) {
    ## 构造文件名
    filename <- sprintf("%03d.csv", i)
    filepath <- file.path(directory, filename)
    
    ## 读取 CSV 文件
    data <- read.csv(filepath)
    
    ## 获取完全观测的行（硫酸盐和硝酸盐都不为 NA）
    complete_data <- data[complete.cases(data), ]
    nobs <- nrow(complete_data)
    
    ## 如果完全观测数大于阈值，计算相关性
    if (nobs > threshold) {
      correlation <- cor(complete_data$sulfate, complete_data$nitrate)
      correlations <- c(correlations, correlation)
    }
  }
  
  ## 返回相关性向量
  correlations
}