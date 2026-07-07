# Programming Assignment 3 任务详解

## 项目背景

### 数据来源
本作业使用的数据来自美国卫生与公众服务部（U.S. Department of Health and Human Services）运营的**Hospital Compare网站**（http://hospitalcompare.hhs.gov）。该网站旨在提供全美超过4,000家Medicare认证医院的质量护理数据。

### 数据用途
这些数据集被用于多种目的，包括：
- 评估医院护理质量
- 确定医院是否因未能提供高质量护理而被罚款
- 比较不同医院在特定疾病治疗上的表现

### 数据文件
作业压缩包`ProgAssignment3-data.zip`包含三个文件：

| 文件名 | 描述 |
|--------|------|
| `outcome-of-care-measures.csv` | 包含超过4,000家医院的心脏病发作、心力衰竭和肺炎的30天死亡率和再入院率数据 |
| `hospital-data.csv` | 包含每家医院的详细信息 |
| `Hospital_Revised_Flatfiles.pdf` | 变量说明文档（代码手册） |

### 重要提示
- 变量编号对应PDF文档中的表格编号（如Table 19和Table 11）
- "Hospital Name"是`outcome-of-care-measures.csv`文件的第2列
- 需要将工作目录设置为解压数据的目录

---

## 任务1：绘制30天心梗死亡率直方图

### 目标
读取结果数据，初步探索数据集，并生成30天心梗死亡率的直方图。

### 具体要求
1. 使用`read.csv`函数读取`outcome-of-care-measures.csv`文件
2. 设置`colClasses = "character"`参数
3. 查看数据的前几行
4. 了解数据集规模（行数和列数）
5. 查看列名
6. 将第11列（30天心梗死亡率）转换为数值型
7. 生成直方图

### 涉及概念
- 数据导入
- 数据类型转换
- 基础可视化

---

## 任务2：best()函数 - 查找州内最佳医院

### 函数签名
```r
best <- function(state, outcome)
```

### 功能描述
返回指定州中，对指定结果具有**最低**（最佳）30天死亡率的医院名称。

### 参数说明
| 参数 | 类型 | 描述 |
|------|------|------|
| `state` | 字符 | 2字符州名缩写 |
| `outcome` | 字符 | 结果类型："heart attack"、"heart failure"或"pneumonia" |

### 处理规则

#### 数据排除
- 医院如果没有指定结果的死亡率数据，应从排名中排除

#### 平局处理
- 如果多家医院死亡率相同：
  1. 按医院名称**字母顺序**排序
  2. 选择排序后的**第一家**医院

#### 错误处理
| 错误条件 | 错误消息 |
|----------|----------|
| 无效的州名 | "invalid state" |
| 无效的结果名 | "invalid outcome" |

### 使用示例
```r
best("TX", "heart attack")     # 返回 "CYPRESS FAIRBANKS MEDICAL CENTER"
best("TX", "heart failure")    # 返回 "FORT DUNCAN MEDICAL CENTER"
best("MD", "heart attack")     # 返回 "JOHNS HOPKINS HOSPITAL, THE"
best("MD", "pneumonia")        # 返回 "GREATER BALTIMORE MEDICAL CENTER"
best("BB", "heart attack")     # 抛出错误: invalid state
best("NY", "heart attack")     # 抛出错误: invalid outcome
```

### 输出文件
将代码保存为 **`best.R`**

---

## 任务3：rankhospital()函数 - 州内医院排名

### 函数签名
```r
rankhospital <- function(state, outcome, num = "best")
```

### 功能描述
返回指定州中，对指定结果具有指定排名的医院名称。

### 参数说明
| 参数 | 类型 | 描述 |
|------|------|------|
| `state` | 字符 | 2字符州名缩写 |
| `outcome` | 字符 | 结果类型："heart attack"、"heart failure"或"pneumonia" |
| `num` | 字符/整数 | "best"、"worst"或表示排名的整数 |

### 排名规则
- **较小数字**表示更好的排名（死亡率越低排名越好）
- `num = "best"`：返回第1名
- `num = "worst"`：返回最后一名
- `num = n`：返回第n名

### 处理规则

#### 数据排除
- 没有指定结果数据的医院应排除

#### 平局处理
- 多所医院死亡率相同时，按**医院名称字母顺序**打破平局
- 例如：死亡率同为8.7的两家医院，名称"Cypress"排在"Detar"前面

#### 排名超出范围
- 如果`num`大于该州的医院数量，返回`NA`

#### 错误处理
| 错误条件 | 错误消息 |
|----------|----------|
| 无效的州名 | "invalid state" |
| 无效的结果名 | "invalid outcome" |

### 使用示例
```r
rankhospital("TX", "heart failure", 4)     # 返回 "DETAR HOSPITAL NAVARRO"
rankhospital("MD", "heart attack", "worst") # 返回 "HARFORD MEMORIAL HOSPITAL"
rankhospital("MN", "heart attack", 5000)    # 返回 NA
```

### 排序机制说明
示例数据展示了德克萨斯州（TX）心力衰竭最低30天死亡率排名：

| 医院名称 | 死亡率 | 排名 |
|----------|--------|------|
| FORT DUNCAN MEDICAL CENTER | 8.1 | 1 |
| TOMBALL REGIONAL MEDICAL CENTER | 8.5 | 2 |
| CYPRESS FAIRBANKS MEDICAL CENTER | 8.7 | 3 |
| DETAR HOSPITAL NAVARRO | 8.7 | 4 |
| METHODIST HOSPITAL, THE | 8.8 | 5 |
| MISSION REGIONAL MEDICAL CENTER | 8.8 | 6 |

### 关键函数提示
可使用`order()`函数对多个向量进行排序（一个向量用于打破另一个向量的平局）

### 输出文件
将代码保存为 **`rankhospital.R`**

---

## 任务4：rankall()函数 - 所有州医院排名

### 函数签名
```r
rankall <- function(outcome, num = "best")
```

### 功能描述
返回一个数据框，包含每个州中具有指定排名的医院。

### 参数说明
| 参数 | 类型 | 描述 |
|------|------|------|
| `outcome` | 字符 | 结果类型："heart attack"、"heart failure"或"pneumonia" |
| `num` | 字符/整数 | "best"、"worst"或表示排名的整数 |

### 返回值
返回一个**2列数据框**：

| 列名 | 描述 |
|------|------|
| `hospital` | 医院名称（字符向量） |
| `state` | 州名缩写（2字符） |

### 处理规则

#### 数据排除
- 没有指定结果数据的医院应排除

#### 平局处理
- 与`rankhospital()`函数处理方式相同

#### 特殊处理
- 每个州都必须有返回值（某些可能为`NA`）
- 如果`num`大于该州的医院数量，该州返回`NA`

#### 错误处理
| 错误条件 | 错误消息 |
|----------|----------|
| 无效的结果名 | "invalid outcome" |

### 重要限制
⚠️ **此函数不应调用`rankhospital()`函数**

### 使用示例
```r
# 前10个州中排名第20的心梗医院
head(rankall("heart attack", 20), 10)

# 肺炎最差医院的后3个
tail(rankall("pneumonia", "worst"), 3)

# 心力衰竭默认排名（最佳）的后10个
tail(rankall("heart failure"), 10)
```

### 输出示例（部分）
```
> head(rankall("heart attack", 20), 10)
                    hospital state
AK                    <NA>    AK
AL D W MCMILLAN MEMORIAL HOSPITAL    AL
AR ARKANSAS METHODIST MEDICAL CENTER    AR
AZ JOHN C LINCOLN DEER VALLEY HOSPITAL    AZ
CA SHERMAN OAKS HOSPITAL    CA
CO SKY RIDGE MEDICAL CENTER    CO
CT MIDSTATE MEDICAL CENTER    CT
DC                    <NA>    DC
DE                    <NA>    DE
FL SOUTH FLORIDA BAPTIST HOSPITAL    FL
```

### 输出文件
将代码保存为 **`rankall.R`**

---

## 核心要点总结

| 任务 | 函数名 | 输入 | 输出 | 文件 |
|------|--------|------|------|------|
| 1 | - | 数据文件 | 直方图 | - |
| 2 | `best()` | state, outcome | 医院名称 | `best.R` |
| 3 | `rankhospital()` | state, outcome, num | 医院名称 | `rankhospital.R` |
| 4 | `rankall()` | outcome, num | 数据框 | `rankall.R` |

### 关键技术点
1. **数据读取**：使用`read.csv`，注意`colClasses`
2. **列索引映射**：
   - 心梗：第11列
   - 心衰：第17列  
   - 肺炎：第23列
3. **数据类型转换**：字符→数值（`as.numeric`）
4. **缺失值处理**：排除`NA`数据
5. **排序**：使用`order()`处理多级排序
6. **错误处理**：使用`stop()`抛出特定错误消息
7. **平局处理**：按医院名称字母顺序