# 任务4：rankall()函数 - 所有州医院排名

rankall <- function(outcome, num = "best") {
    # 读取结果数据
    data <- read.csv("rprog_data_ProgAssignment3-data/outcome-of-care-measures.csv",
                     colClasses = "character")
    
    # 验证outcome参数
    valid_outcomes <- c("heart attack", "heart failure", "pneumonia")
    if (!outcome %in% valid_outcomes) {
        stop("invalid outcome")
    }
    
    # 根据outcome确定列索引
    col_index <- ifelse(outcome == "heart attack", 11,
                        ifelse(outcome == "heart failure", 17, 23))
    
    # 将死亡率列转换为数值型
    data[, col_index] <- as.numeric(data[, col_index])
    
    # 获取所有州名并按字母顺序排序
    states <- sort(unique(data[, 7]))
    
    # 初始化结果数据框
    result <- data.frame(hospital = character(), state = character(), 
                         stringsAsFactors = FALSE)
    
    # 对每个州进行处理
    for (state in states) {
        # 筛选指定州的数据
        state_data <- data[data[, 7] == state, ]
        
        # 排除死亡率缺失的医院
        valid_data <- state_data[!is.na(state_data[, col_index]), ]
        
        # 按死亡率和医院名称排序
        sorted_indices <- order(valid_data[, col_index], valid_data[, 2])
        sorted_data <- valid_data[sorted_indices, ]
        
        # 确定要返回的排名
        if (num == "best") {
            rank_num <- 1
        } else if (num == "worst") {
            rank_num <- nrow(sorted_data)
        } else {
            rank_num <- num
        }
        
        # 获取排名对应的医院
        if (rank_num > nrow(sorted_data)) {
            hospital_name <- NA
        } else {
            hospital_name <- sorted_data[rank_num, 2]
        }
        
        # 添加到结果
        result <- rbind(result, data.frame(hospital = hospital_name, 
                                           state = state, 
                                           stringsAsFactors = FALSE))
    }
    
    return(result)
}
