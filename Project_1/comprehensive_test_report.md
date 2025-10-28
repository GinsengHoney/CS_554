# 测试报告 - Test Report: 6 Programs Testing

## 测试文件列表 - Test File List

1. quadratic.while
2. primescounter.while  
3. madprimes.while
4. countTriangularNumbers.while
5. closest_prime.while
6. chain_prime.while

---

## 测试结果汇总表 - Test Results Summary Table

| 文件名 | 状态 | 错误类型 | 行号 |
|--------|------|----------|------|
| quadratic.while | ❌ **失败** | RuntimeError | Line 11 |
| primescounter.while | ❌ **失败** | SyntaxError | Line 40 |
| madprimes.while | ❌ **失败** | SyntaxError | Line 636 |
| countTriangularNumbers.while | ❌ **失败** | TypeError | - |
| closest_prime.while | ❌ **失败** | KeyError | Line 9 |
| chain_prime.while | ❌ **失败** | KeyError | - |

**总结**: 0/6 个文件成功编译 ❌

---

## 详细错误分析 - Detailed Error Analysis

### **1. quadratic.while** ❌

**错误信息:**
```
RuntimeError: '.' unexpected on line 11
```

**错误详情:**
```
Token(type='var', value="it's", line=11, column=6)
```

**问题分析:**
- Line 11 实际代码是：`if discriminant < 0 then`
- 但错误提到 `it's` 来自注释 `-- if it's negative...`
- Scanner在处理注释时可能出了问题
- 或者 `.` 字符在变量名中导致问题

**实际Line 11:**
```while
if discriminant < 0 then  ← 这行没问题
```

**注释Line 11:**
```while
-- if it's negative...  ← 注释中有撇号
```

---

### **2. primescounter.while** ❌

**错误信息:**
```
SyntaxError: Parsing ended prematurely, possibly due to an unexpected token or missing seq token ';'. 
Last token processed was '-' on line 40.
```

**问题:**
- Line 40 有负号 `-`
- 可能是负整数没有正确处理
- 例如: `x := -1;` 

---

### **3. madprimes.while** ❌

**错误信息:**
```
SyntaxError: Parsing ended prematurely, possibly due to an unexpected token or missing seq token ';'. 
Last token processed was '-' on line 636.
```

**问题:**
- 与primescounter.while相同的错误
- Line 636 有负号问题
- 文件很大（636行）

---

### **4. countTriangularNumbers.while** ❌

**错误信息:**
```
TypeError: cannot unpack non-iterable NoneType object
```

**问题:**
- Codegen遇到了None
- 可能是某个expression返回None
- 这是codegen.py的bug

**可能的原因:**
- 某个AST节点处理不当
- 返回的tuple解包失败

---

### **5. closest_prime.while** ❌

**错误信息:**
```
KeyError: 'or'
```

**代码行:**
```while
while not[mod=1 or mod=0] do
```

**问题:**
- WHILE语言不支持 `not[... or ...]` 这种语法
- `not[]` 只接受单一表达式，不支持括号内的逻辑运算符
- **语法不支持**: `or` 在 `not[]` 内部

**WHILE语言的限制:**
- ✅ 支持: `not[expression]`
- ❌ 不支持: `not[exp1 or exp2]`
- ✅ 必须写成: `not[exp1] and not[exp2]`

**修复建议:**
将 `not[mod=1 or mod=0]` 改为:
```while
while not[mod=1] and not[mod=0] do
```

---

### **6. chain_prime.while** ❌

**错误信息:**
```
KeyError: 'or'
```

**问题:**
- 与closest_prime.while相同
- `not[... or ...]` 语法不支持

---

## 错误分类 - Error Classification

### **类型1: 语法不支持 (Unsupported Syntax)** - 3个文件

| 文件 | 问题 |
|------|------|
| closest_prime.while | `not[... or ...]` 不支持 |
| chain_prime.while | `not[... or ...]` 不支持 |
| quadratic.while | 可能是变量名问题 |

**解决方案:**
需要手动修改这些文件，将:
```while
not[exp1 or exp2]
```
改为:
```while
not[exp1] and not[exp2]
```

---

### **类型2: 负整数问题 (Negative Integer)** - 2个文件

| 文件 | 问题 |
|------|------|
| primescounter.while | Line 40: 负号 |
| madprimes.while | Line 636: 负号 |

**可能原因:**
- 表达式中的负整数没有正确处理
- 例如: `x := -1;` vs `x := 0 - 1;`

---

### **类型3: Codegen Bug** - 1个文件

| 文件 | 问题 |
|------|------|
| countTriangularNumbers.while | NoneType unpacking error |

**问题:**
- Codegen在某些情况下返回None
- 需要调试codegen.py

---

## 问题统计 - Problem Statistics

### **按错误类型分类:**

| 错误类型 | 数量 | 文件 |
|---------|------|------|
| 语法不支持 (`not[... or ...]`) | 2 | closest_prime.while, chain_prime.while |
| 负整数问题 | 2 | primescounter.while, madprimes.while |
| Scanner/Parser问题 | 1 | quadratic.while |
| Codegen Bug | 1 | countTriangularNumbers.while |

---

## 需要修复的问题 - Issues to Fix

### **优先级1: 高优先级 (High Priority)**

1. **分析countTriangularNumbers.while的TypeError**
   - 需要查看codegen.py为什么返回None
   - 调试expression处理

2. **分析负整数问题**
   - 检查primescounter.while和madprimes.while
   - 确保scanner正确处理负整数

---

### **优先级2: 中优先级 (Medium Priority)**

3. **分析quadratic.while的Scanner问题**
   - 检查为什么line 11出错
   - 可能是注释处理问题

---

### **优先级3: 低优先级 (Low Priority - 需要手动修改源文件)**

4. **修改closest_prime.while和chain_prime.while**
   - 将 `not[... or ...]` 改为 `not[...] and not[...]`
   - 这是WHILE语言的限制，不是编译器的bug

---

## 结论 - Conclusion

### **测试结果:**
- ❌ 所有6个文件都失败了
- 成功率: **0%**

### **主要问题:**
1. **WHILE语法限制**: `not[... or ...]` 不支持 (2个文件)
2. **负整数处理**: 可能有问题 (2个文件)
3. **Codegen Bug**: NoneType错误 (1个文件)
4. **Scanner问题**: 点号处理 (1个文件)

### **下一步:**
1. 先修复countTriangularNumbers.while的TypeError（最重要）
2. 分析负整数问题
3. 手动修改不支持的语法

---

**测试日期**: 2024  
**测试文件数**: 6  
**成功数**: 0  
**失败数**: 6  
**成功率**: 0%


