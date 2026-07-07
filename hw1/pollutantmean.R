pollutantmean <- function(directory, pollutant, id = 1:332) {
  ## 初始化一个空向量，用于存储所有需要计算的污染物值
  all_values <- c()
  
  ## 遍历所有指定的监测器 ID
  for (i in id) {
    ## 构造文件名（需要补零到3位，如 001.csv, 012.csv, 332.csv）
    filename <- sprintf("%03d.csv", i)
    filepath <- file.path(directory, filename)
    
    ## 读取 CSV 文件
    data <- read.csv(filepath)
    
    ## 提取指定污染物的数据，并移除 NA 值
    pollutant_data <- data[[pollutant]]
    valid_data <- pollutant_data[!is.na(pollutant_data)]
    
    ## 将有效数据添加到总向量中
    all_values <- c(all_values, valid_data)
  }
  
  ## 返回平均值
  mean(all_values)
}