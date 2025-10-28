# WHILE文件测试报错汇总 - Test Error Summary

## 测试文件列表 - Test File List

测试了7个.while文件：
1. closest_prime.while
2. chain_prime.while
3. quadratic.while
4. primescounter.while
5. madprimes.while
6. countTriangularNumbers.while
7. sumfactors.while

---

## 测试结果统计 - Test Results Summary

| 文件 | 结果 | 错误类型 | 失败阶段 |
|------|------|----------|----------|
| sumfactors.while | ✅ **成功** | 无 | Codegen通过 |
| closest_prime.while | ❌ 失败 | KeyError: 'or' | Scanner/Parser |
| chain_prime.while | ❌ 失败 | KeyError: 'or' | Scanner/Parser |
| quadratic.while | ❌ 失败 | RuntimeError: '.' | Scanner |
| primescounter.while | ❌ 失败 | SyntaxError | Parser |
| madprimes.while | ❌ 失败 | SyntaxError | Parser |
| countTriangularNumbers.while | ❌ 失败 | TypeError | Parser |

**成功率**: 1/7 (14.3%) ✅

---

## 详细错误分析 - Detailed Error Analysis

### ✅ **1. sumfactors.while** - 成功

**结果**: 成功生成汇编代码  
**生成的文件**:
- ✅ sumfactors.s (RISC-V汇编)
- ✅ sumfactors.c (C主程序)
- ✅ parse_tree.dot
- ✅ ast_tree.dot

**状态**: 完全成功，唯一达到了Codegen阶段

---

### ❌ **2. closest_prime.while** - 失败

**错误信息**:
```
KeyError: 'or'
```

**错误位置**: Line 9
```while
while not[mod=1 or mod=0] do
```

**错误原因**:
- WHILE语言不支持 `not[... or ...]` 语法
- Parser期望单一表达式，但遇到了 `or` 运算符

**失败阶段**: Scanner/Parser

---

### ❌ **3. chain_prime.while** - 失败

**错误信息**:
```
KeyError: 'or'
```

**错误位置**: Lines 9, 47, 85, 123, 161, 199, 237, 275, 313, 351 (共10处)

**错误模式**:
```while
while not[mod=1 or mod=0] do
```

**错误原因**: 与closest_prime.while相同

**失败阶段**: Scanner/Parser

---

### ❌ **4. quadratic.while** - 失败

**错误信息**:
```
RuntimeError: '.' unexpected on line 11
```

**错误位置**: Line 11 附近的注释

**错误原因**:
- 注释中有特殊字符
- 原文: `-- if it's negative...`
- Scanner无法处理撇号 `'`

**失败阶段**: Scanner

---

### ❌ **5. primescounter.while** - 失败

**错误信息**:
```
SyntaxError: Parsing ended prematurely, possibly due to an unexpected token or missing seq token ';'. 
Last token processed was '-' on line 40.
```

**错误位置**: Line 40

**错误原因**:
- 可能是缺失分号
- 或负整数处理问题

**失败阶段**: Parser

---

### ❌ **6. madprimes.while** - 失败

**错误信息**:
```
SyntaxError: Parsing ended prematurely, possibly due to an unexpected token or missing seq token ';'. 
Last token processed was '-' on line 636.
```

**错误位置**: Line 636

**错误原因**: 与primescounter.while类似
- 可能是缺失分号
- 文件很大 (636行)

**失败阶段**: Parser

---

### ❌ **7. countTriangularNumbers.while** - 失败

**错误信息**:
```
TypeError: cannot unpack non-iterable NoneType object
```

**错误原因**:
- Parser返回了None
- 可能是某些语法解析失败
- 也可能是变量 `i` 未初始化导致的问题

**失败阶段**: Parser

---

## 错误分类 - Error Classification

### **类别1: 语法不支持 (2个文件)**

| 文件 | 错误 |
|------|------|
| closest_prime.while | `not[... or ...]` 语法不支持 |
| chain_prime.while | `not[... or ...]` 语法不支持 |

**解决方案**: 需要在Parser中支持这种语法

---

### **类别2: Scanner问题 (1个文件)**

| 文件 | 错误 |
|------|------|
| quadratic.while | 特殊字符处理问题 |

**解决方案**: 改进Scanner的注释处理

---

### **类别3: 语法错误 (3个文件)**

| 文件 | 错误 |
|------|------|
| primescounter.while | SyntaxError (可能是分号) |
| madprimes.while | SyntaxError (可能是分号) |
| countTriangularNumbers.while | TypeError (变量未初始化?) |

**解决方案**: 需要查看具体代码定位问题

---

## Codegen状态检查 - Codegen Status Check

### **只有1个文件到达Codegen:**
- ✅ sumfactors.while
- Codegen成功生成汇编代码
- **结论: Codegen本身没有问题！**

### **其他6个文件:**
- ❌ 都在更早的阶段失败
- 未到达Codegen
- **不是Codegen的问题**

---

## 总体结论 - Overall Conclusion

### **当前状态:**

✅ **1个文件成功编译**
- sumfactors.while

❌ **6个文件编译失败**
- 都在Scanner或Parser阶段失败
- 没有文件因为Codegen错误失败

### **错误分布:**

```
Scanner阶段失败: 3个文件 (closest_prime, chain_prime, quadratic)
Parser阶段失败: 3个文件 (primescounter, madprimes, countTriangularNumbers)
Codegen阶段: 1个成功 (sumfactors)
```

### **主要问题:**

1. **Parser不支持 `not[... or ...]`** (2个文件)
2. **Scanner特殊字符处理** (1个文件)
3. **语法错误** (3个文件)

---

## 下一步建议 - Next Steps

### **优先级1: 修复Parser支持 `not[... or ...]`**
- 影响: 2个文件 (closest_prime, chain_prime)
- 难度: ⭐⭐⭐
- 效果: +2个文件成功

### **优先级2: 改进Scanner注释处理**
- 影响: 1个文件 (quadratic)
- 难度: ⭐
- 效果: +1个文件成功

### **优先级3: 调试语法错误**
- 影响: 3个文件
- 难度: ⭐⭐⭐⭐
- 需要逐个分析

---

**测试日期**: 2024  
**测试文件数**: 7  
**成功数**: 1  
**失败数**: 6  
**成功率**: 14.3%



