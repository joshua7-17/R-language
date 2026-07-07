# 任务2：best()函数 - 查找州内最佳医院

best <- function(state, outcome) {
    # 读取结果数据
    data <- read.csv("rprog_data_ProgAssignment3-data/outcome-of-care-measures.csv",
                     colClasses = "character")
    
    # 验证outcome参数
    valid_outcomes <- c("heart attack", "heart failure", "pneumonia")
    if (!outcome %in% valid_outcomes) {
        stop("invalid outcome")
    }
    
    # 验证state参数
    if (!state %in% data[, 7]) {
        stop("invalid state")
    }
    
    # 根据outcome确定列索引
    # 心梗=11, 心衰=17, 肺炎=23
    col_index <- ifelse(outcome == "heart attack", 11,
                        ifelse(outcome == "heart failure", 17, 23))
    
    # 筛选指定州的数据
    state_data <- data[data[, 7] == state, ]
    
    # 将死亡率列转换为数值型
    state_data[, col_index] <- as.numeric(state_data[, col_index])
    
    # 排除死亡率缺失的医院
    valid_data <- state_data[!is.na(state_data[, col_index]), ]
    
    # 找到最小死亡率
    min_rate <- min(valid_data[, col_index])
    
    # 找到所有达到最小死亡率的医院
    best_hospitals <- valid_data[valid_data[, col_index] == min_rate, 2]
    
    # 按字母顺序排序并返回第一个
    best_hospital <- sort(best_hospitals)[1]
    
    return(best_hospital)
}
