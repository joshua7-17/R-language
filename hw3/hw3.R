# Programming Assignment 3 - 任务1：探索数据和绘制直方图

# 1. 读取数据
outcome <- read.csv("rprog_data_ProgAssignment3-data/outcome-of-care-measures.csv", 
                    colClasses = "character")

# 2. 查看前几行
head(outcome)

# 3. 查看数据规模
dim(outcome)

# 4. 查看列名
names(outcome)

# 5. 将第11列（30天心梗死亡率）转换为数值型
outcome[, 11] <- as.numeric(outcome[, 11])

# 6. 生成直方图
hist(outcome[, 11], 
     main = "Hospital 30-Day Death (Mortality) Rates from Heart Attack", 
     xlab = "30-Day Death Rate", 
     col = "lightblue")
