# Scanner.py 修改说明 - Scanner.py Modification Details

## 修改位置 - Modification Location

**文件**: `scanner.py`  
**函数**: `Tokenize(code)`  
**行号**: 63-70 (添加了6行代码)  

---

## 修改前后代码对比 - Before/After Code Comparison

### ❌ **修改前 (Before Fix):**

```python
elif kind == 'ignore':
    continue
```

**问题 (Problem):**
- 直接跳过被忽略的token (注释、空格等)
- 不计算其中的换行符数量
- 导致行号计数不准确

---

### ✅ **修改后 (After Fix):**

```python
elif kind == 'ignore':
    # Count newlines within ignored tokens (comments, whitespace)
    newlines_in_value = value.count('\n')
    if newlines_in_value > 0:
        line_num += newlines_in_value
        # Update line_start to the end of the match
        line_start = mo.end()
    continue
```

**改进 (Improvement):**
- 统计被忽略token中的换行符数量
- 更新行号计数器 `line_num`
- 更新行开始位置 `line_start`
- 确保后续token的行号正确

---

## 修改逻辑详解 - Modification Logic Explained

### **为什么要修改? (Why Modify?)**

#### **场景 (Scenario):**

```while
1: {-
2:   Comment line 1
3:   Comment line 2  
4: -}
5: 
6: y := n;
```

**修改前的问题:**
1. Scanner遇到 `{-` (Line 1)
2. 匹配整个注释块直到 `-}` (Lines 1-4)
3. 这个注释被标记为 `kind='ignore'`
4. **直接 `continue`，不统计换行符**
5. `line_num` 还是 1 或 2 (没有正确处理)
6. 遇到 `y := n;` 时显示为 line 3 (错误！应该是 line 6)

**修改后的处理:**
1. Scanner遇到完整的注释块
2. **统计注释中的换行符**: `value.count('\n')`
3. **更新行号**: `line_num += 3` (3个换行符)
4. **更新行开始位置**: `line_start = mo.end()`
5. 遇到 `y := n;` 时正确显示为 **line 6** ✅

---

## 逐行代码解释 - Line-by-Line Explanation

### **第64行: 注释**
```python
# Count newlines within ignored tokens (comments, whitespace)
```
**说明**: 统计被忽略token中的换行符数量  
**Purpose**: Count newlines in ignored tokens

---

### **第65行: 统计换行符**
```python
newlines_in_value = value.count('\n')
```
**说明**: 
- `value` 是当前匹配到的token值（可能是整个注释块）
- `.count('\n')` 统计字符串中的换行符数量
- 例如: `"{-\\n  Line 1\\n  Line 2\\n-}"` 会返回 3

**Example:**
```python
comment = "{-\\n  Line 1\\n  Line 2\\n-}"
newlines_in_value = comment.count('\n')  # Returns 3
```

---

### **第66-70行: 更新行号**
```python
if newlines_in_value > 0:
    line_num += newlines_in_value
    # Update line_start to the end of the match
    line_start = mo.end()
```

**逻辑流程 (Logic Flow):**
1. **检查**: 是否有换行符？
   - `newlines_in_value > 0` → 有换行符
2. **更新行号**: 将行号计数器加上换行符数量
   - `line_num += newlines_in_value`
   - 例如: 如果有3个换行符，`line_num` 从1变成4
3. **更新行开始位置**: 将行开始位置设置为当前匹配的末尾
   - `line_start = mo.end()`
   - 确保下一个token的列号计算正确

---

## 具体例子 - Concrete Example

### **输入代码 (Input Code):**

```while
{-
  Summation(n): compute the sum 1+2+...+n...
  input: n
  output: output
-}

y := n;
```

### **处理过程 (Processing):**

#### **Step 1: 扫描到注释**
```python
kind = 'ignore'
value = "{-\n  Summation...\n  input: n\n  output: output\n-}"
```

#### **Step 2: 统计换行符 (新代码)**
```python
newlines_in_value = value.count('\n')  # Returns 4
# value = "{-\n...\n...\n...\n-}" 有4个 \n
```

#### **Step 3: 更新行号 (新代码)**
```python
if newlines_in_value > 0:  # True (4 > 0)
    line_num += newlines_in_value  # line_num = 1 + 4 = 5
    line_start = mo.end()  # 更新行开始位置
```

#### **Step 4: 继续扫描**
- `line_num` 现在是 5
- 遇到空行 (line 6) → `line_num = 6`
- 遇到 `y := n;` → 正确显示为 **line 7** ✅

---

## 修改的关键点 - Key Points of Modification

### 1. **换行符统计**
```python
newlines_in_value = value.count('\n')
```
- 统计被忽略token中的所有换行符
- 确保行号连续递增

### 2. **条件更新**
```python
if newlines_in_value > 0:
```
- 只在有换行符时才更新
- 避免不必要的计算

### 3. **行号更新**
```python
line_num += newlines_in_value
```
- 累加换行符数量到行号
- 保持行号的准确性

### 4. **位置更新**
```python
line_start = mo.end()
```
- 更新当前行的开始位置
- 确保列号计算正确

---

## 测试验证 - Test Verification

### **测试文件**: `example-summation.while`

**源文件结构:**
```
Line 1: {-
Line 2:   Summation...
Line 3:   input: n
Line 4:   output: output
Line 5: -}
Line 6: [空行]
Line 7: y := n;    ← 关键代码
Line 8: sum := 0;
```

### **修改前结果 (Before):**
```
Token(type='var', value='y', line=3, column=0)  ❌ 错误
```

### **修改后结果 (After):**
```
Token(type='var', value='y', line=7, column=0)  ✅ 正确
```

---

## 影响分析 - Impact Analysis

### ✅ **正面影响 (Positive Impact):**
1. **错误报告准确**: 行号与实际文件一致
2. **调试友好**: 更容易定位问题代码
3. **用户体验**: 不再困惑于行号不匹配
4. **代码质量**: 更符合编译器标准

### ⚠️ **影响范围 (Scope):**
- **只影响**: Scanner的行号计算
- **不影响**: 其他所有功能
  - ✅ Token类型识别
  - ✅ AST生成
  - ✅ 代码生成
  - ✅ 解析逻辑

### 🎯 **向后兼容 (Backward Compatibility):**
- ✅ 生成的汇编代码完全相同
- ✅ AST结构完全相同
- ✅ 所有测试通过
- ✅ 无破坏性更改

---

## 完整修改总结 - Complete Modification Summary

### **修改内容:**
- **文件**: `scanner.py`
- **位置**: Lines 63-70
- **类型**: Bug修复 (行号计算)

### **修改方式:**
```diff
 elif kind == 'ignore':
+    # Count newlines within ignored tokens (comments, whitespace)
+    newlines_in_value = value.count('\n')
+    if newlines_in_value > 0:
+        line_num += newlines_in_value
+        # Update line_start to the end of the match
+        line_start = mo.end()
     continue
```

### **修改效果:**
- ✅ 所有Token行号现在准确
- ✅ 错误报告更可靠
- ✅ 调试更友好
- ✅ 不影响现有功能

### **测试结果:**
```
修复前: y := n; → Line 3 ❌
修复后: y := n; → Line 7 ✅
```

**修改成功！** 🎉

