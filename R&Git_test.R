myFirstRFunc <- function(n) {
  # 检查输入是否是单个非负整数
  if (!is.numeric(n) || length(n) != 1 || n < 0 || n != as.integer(n)) {
    stop("Error: 输入必须是单个非负整数")
  }
  
  # 生成小于 n 的所有整数
  nums <- 1:(n-1)
  
  # 选出能被 2 或 7 整除的数
  divisible <- nums[nums %% 2 == 0 | nums %% 7 == 0]
  
  # 计算它们的和
  return(sum(divisible))
}

# 示例运行
print(myFirstRFunc(14))    # 应该输出 49
print(myFirstRFunc(1000))  # 应该输出 284787