# 任务3：rankhospital()函数 - 州内医院排名

rankhospital <- function(state, outcome, num = "best") {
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
    col_index <- ifelse(outcome == "heart attack", 11,
                        ifelse(outcome == "heart failure", 17, 23))
    
    # 筛选指定州的数据
    state_data <- data[data[, 7] == state, ]
    
    # 将死亡率列转换为数值型
    state_data[, col_index] <- as.numeric(state_data[, col_index])
    
    # 排除死亡率缺失的医院
    valid_data <- state_data[!is.na(state_data[, col_index]), ]
    
    # 按死亡率和医院名称排序
    # order()先按死亡率排序，再按医院名称排序
    sorted_indices <- order(valid_data[, col_index], valid_data[, 2])
    sorted_data <- valid_data[sorted_indices, ]
    
    # 确定要返回的排名
    if (num == "best") {
        num <- 1
    } else if (num == "worst") {
        num <- nrow(sorted_data)
    } else if (is.numeric(num)) {
        if (num > nrow(sorted_data)) {
            return(NA)
        }
    } else {
        num <- as.numeric(num)
        if (num > nrow(sorted_data)) {
            return(NA)
        }
    }
    
    # 返回指定排名的医院名称
    return(sorted_data[num, 2])
}
