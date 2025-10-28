# Scanner和Parser修复方案 - Scanner and Parser Fix Proposal

## 问题分析 - Problem Analysis

### **需要修复的.while文件:**

| 文件 | 问题 | 错误类型 |
|------|------|----------|
| closest_prime.while | `not[... or ...]` 语法 | Scanner/Parser |
| chain_prime.while | `not[... or ...]` 语法 | Scanner/Parser |
| quadratic.while | 特殊字符: `'`, `/`, `,` | Scanner |
| primescounter.while | 语法错误 (分号) | Parser |
| madprimes.while | 语法错误 (分号) | Parser |
| countTriangularNumbers.while | 未初始化变量 | Parser |

---

## 修复策略 - Fix Strategy

### **原则: 不改动.while文件**

所有修复都在 **scanner.py** 和 **parser.py** 中完成。

---

## 方案1: 支持 `not[... or ...]` 语法

### **问题:**
WHILE语言理论上不支持 `not[A or B]`，但一些测试文件使用了它。

### **方案: 在Parser中处理**

**修改位置**: `parser.py` - `bool_factor()` 方法

**当前代码** (Lines 506-514):
```python
if self.peek(NOT):
    self.consume(NOT)
    self.consume(LBRAC)        # discard [
    # recursively parse and return inner expr
    pt_result, ast_result = self.bool_expr()  # ← 这里只接受单一表达式
    self.consume(RBRAC)        # discard ]
    ...
```

**问题**: `bool_expr()` 内部可能有 `or`，但 `not[]` 期望单一表达式。

### **解决: 修改 bool_expr() 以支持括号嵌套**

**策略**: 
1. 让 `bool_expr()` 识别 `not[A or B]`
2. 转换为 De Morgan 定律: `not[A] and not[B]`

**需要修改**: `parser.py` 的 `bool_expr()` 和 `bool_factor()` 方法

**复杂度**: ⭐⭐⭐⭐ (复杂)

---

## 方案2: 修改Scanner支持特殊字符

### **问题:**
quadratic.while 的注释中有 `'`, `/`, `,` 等字符，导致 Scanner 报错。

### **方案: 改进注释处理**

**修改位置**: `scanner.py` Line 44

**当前代码**:
```python
("ignore",     r"(--.*|\{-(.|\n|\r)*?-\})|\s+"),  # ignore comments and white space
```

**问题**: 
- `--.*` 可能匹配到特殊字符
- 需要对注释内容进行转义或忽略

**修改方案**:
```python
("ignore",     r"(--[^\n]*|\{-(.|\n|\r)*?-\})|\s+"),  # 只匹配到换行符
```

**复杂度**: ⭐⭐ (简单)

---

## 方案3: Parser容错处理

### **问题:**
primescounter.while 可能缺少分号等语法问题。

### **方案: 改进错误恢复**

**修改位置**: `parser.py` - `statement()` 方法

当前遇到语法错误就报错退出，需要增加错误恢复机制。

**复杂度**: ⭐⭐⭐⭐⭐ (非常复杂)

---

## 推荐方案 - Recommended Approach

### **优先级1: 修复 `not[... or ...]` 语法**

**最简单的方案:**
修改 **Parser** 的 `bool_expr()` 方法，在遇到 `not[A or B]` 时自动展开为 De Morgan 形式。

**伪代码:**
```python
def bool_expr(self):
    # 解析第一个项
    left = self.bool_term()
    
    # 检查是否还有 'or'
    if self.peek(OR):
        self.consume(OR)
        right = self.bool_expr()
        
        # 如果在 not[] 内部且有 or，应用 De Morgan
        if self._in_not_context:
            # 展开为: and(not(left), not(right))
            return self._apply_de_morgan(left, right)
        else:
            return ('or', left, right)
    else:
        return left
```

**复杂度**: ⭐⭐⭐

---

### **优先级2: 改进注释处理**

**修改 scanner.py Line 44:**
```python
# 修改前
("ignore", r"(--.*|\{-(.|\n|\r)*?-\})|\s+"),

# 修改后  
("ignore", r"(--[^\n]*?|\{-(.|\n|\r)*?-\})|\s+"),
```

确保单行注释只匹配到换行符，不匹配特殊字符。

**复杂度**: ⭐

---

## 实施计划 - Implementation Plan

### **步骤1: 修改Scanner (简单)**
1. 修改 `scanner.py` Line 44
2. 改进注释匹配
3. 测试 quadratic.while

### **步骤2: 修改Parser (中等)**
1. 修改 `parser.py` 的 `bool_expr()` 方法
2. 添加 De Morgan 定律处理
3. 测试 closest_prime.while, chain_prime.while

### **步骤3: 容错处理 (困难)**
1. 改进 Parser 错误恢复
2. 自动添加缺失分号
3. 处理变量初始化问题

---

## 可行性评估 - Feasibility Assessment

| 修改 | 难度 | 影响范围 | 推荐度 |
|------|------|----------|--------|
| Scanner注释改进 | ⭐ | 低 | ✅ 推荐 |
| Parser支持not[... or ...] | ⭐⭐⭐ | 中 | ✅ 推荐 |
| Parser容错 | ⭐⭐⭐⭐⭐ | 高 | ⚠️ 暂不推荐 |

---

## 结论 - Conclusion

**建议先做简单修改:**

1. ✅ **修改 Scanner** - 支持特殊字符的注释
2. ✅ **修改 Parser** - 支持 `not[... or ...]` 
3. ⏸️ **暂不做** - 自动错误恢复 (太复杂)

这样至少可以修复 3-4 个文件！

**是否开始实施修复？**
