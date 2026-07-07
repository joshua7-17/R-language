# 任务：缓存矩阵的逆
# 编写一对函数来缓存矩阵的逆矩阵

# makeCacheMatrix 创建一个特殊的"矩阵"对象，可以缓存其逆
makeCacheMatrix <- function(x = matrix()) {
    inv <- NULL
    
    # 设置矩阵的值
    set <- function(y) {
        x <<- y
        inv <<- NULL  # 矩阵变化时，清空缓存的逆矩阵
    }
    
    # 获取矩阵的值
    get <- function() x
    
    # 设置逆矩阵
    setInverse <- function(inverse) inv <<- inverse
    
    # 获取逆矩阵
    getInverse <- function() inv
    
    # 返回包含所有函数的列表
    list(set = set, get = get,
         setInverse = setInverse,
         getInverse = getInverse)
}


# cacheSolve 计算 makeCacheMatrix 创建的矩阵的逆
# 如果逆已经计算过且矩阵未变化，则从缓存中获取
cacheSolve <- function(x, ...) {
    # 获取缓存的逆矩阵
    inv <- x$getInverse()
    
    # 如果缓存中存在逆矩阵，则直接返回
    if (!is.null(inv)) {
        message("getting cached data")
        return(inv)
    }
    
    # 否则计算逆矩阵
    data <- x$get()
    inv <- solve(data, ...)
    
    # 缓存计算出的逆矩阵
    x$setInverse(inv)
    
    # 返回逆矩阵
    inv
}
