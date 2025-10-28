# Line Number Inconsistency Explanation - 行号不一致解释

## Problem - 问题

**现象 (Observation):**
- Token列表显示: `y := n;` 在 **line 3** (第3行)
- 实际源文件显示: `y := n;` 在 **line 7** (第7行)
- **相差4行**

---

## Root Cause - 根本原因

### 1. **Scanner的行号计算机制 (Scanner's Line Number Calculation)**

查看 `scanner.py` 第44行的代码:

```python
("ignore", r"(--.*|\{-(.|\n|\r)*?-\})|\s+"),  # ignore comments and white space
```

这个正则表达式会：
1. **匹配并忽略** 整个多行注释 `{- ... -}`
2. **继续跟踪文件中的行号**
3. **不会重置** 行号计数器

### 2. **实际过程 (Actual Process)**

**源文件结构:**
```
Line 1: {-
Line 2:   Summation(n): compute the sum 1+2+...+n...
Line 3:   input: n
Line 4:   output: output
Line 5: -}
Line 6: (空行)
Line 7: y := n;
```

**Scanner处理过程:**
1. Scanner遇到 `{-` (Line 1)
2. **匹配整个注释块** (Lines 1-5) 被 `ignore` 规则捕获
3. Scanner跳过整个注释，但不增加行号
4. 由于 `ignore` 规则包含 `(.\n|\r)*`，Scanner会 **消耗这些换行符但不增加行号计数器**
5. 当遇到 `y := n;` 时，它已经扫描了：
   - Line 1的 `{-`
   - Lines 2-4的注释内容 + 换行符
   - Line 5的 `-}`和换行符
   - 但line_num只增加到2或3（因为有些换行符被消耗了）

---

## 详细分析 (Detailed Analysis)

### 代码追踪:

```python
# scanner.py lines 49-67
line_num = 1
line_start = 0
for mo in re.finditer(tok_regex, code):
    kind = mo.lastgroup
    value = mo.group()
    column = mo.start() - line_start
    
    if kind == 'newline':
        line_start = mo.end()
        line_num += 1
        continue
    elif kind == 'ignore':
        continue  # ← 这里！注释中的换行符没有被计数！
```

**问题在于:**

当 `ignore` 规则匹配注释时:
```python
r"(--.*|\{-(.|\n|\r)*?-\})|\s+"
```

这个正则:
- `\{-(.|\n|\r)*?-\}` 会匹配整个注释，包括里面的换行符
- 但 `kind == 'ignore'` 时直接 `continue`
- **没有增加 line_num**，因为注释被当作一个整体的token处理

**所以:**
- 注释块 `{-...-}` 覆盖了 Lines 1-5 (5个换行符)
- 但Scanner的行号可能只从1增加到3
- 剩余的2-3个换行符"丢失"了

---

## 具体计算 (Specific Calculation)

**源文件:**
```
1: {-
2:   Summation(n)...
3:   input: n
4:   output: output
5: -}
6: [空行]
7: y := n;  ← 实际Line 7
```

**Scanner遇到:**
1. Line 1: `{-` 开始
2. Lines 2-4: 注释内容 + 3个换行符
3. Line 5: `-}` + 换行符
4. 总共消耗了: 5个换行符
5. 但line_num可能只增加到3

**为什么是line 3而不是line 7？**

- 注释块作为一个整体被处理
- 其中的换行符被消耗但没有被 `line_num` 计数
- 所以 `y := n;` 的行号显示为3而不是7

---

## 解决方案 (Solutions)

### Option 1: 修复Scanner (推荐) - Fix Scanner

修改 `scanner.py` 来计算注释中的行号:

```python
elif kind == 'ignore':
    # Count newlines within ignored tokens
    newlines_in_value = value.count('\n')
    if newlines_in_value > 0:
        line_num += newlines_in_value
        line_start = mo.end()
    continue
```

### Option 2: 接受当前行为 - Accept Current Behavior

这是很多编译器的常见行为:
- **物理行号** (Physical line number): 文件中实际的行号
- **符号行号** (Semantic line number): 经过预处理器后的行号

当前Scanner使用的是**物理行号**，但由于忽略了整个注释块，导致行号不匹配。

### Option 3: 分别处理注释 - Separate Comment Handling

将注释处理的逻辑分离:

```python
token_specification = [
    # ... other tokens
    ("comment", r"\{-(.|\n|\r)*?-\}"),  # Comments (需要单独处理)
    ("ignore", r"(--.*|\s+"),            # Other ignorable content
]
```

然后:
```python
elif kind == 'comment':
    newlines = value.count('\n')
    line_num += newlines
    continue
```

---

## 当前行为的影响 - Impact of Current Behavior

### 对解析器的影响:
- ⚠️ **错误的行号** 在错误报告中
- ⚠️ 调试困难（行号不匹配）
- ⚠️ 用户困惑（报告的行号和实际文件不符）

### 对项目的影响:
- ✅ **不影响功能** (生成的汇编代码是正确的)
- ⚠️ **影响调试** (当有语法错误时，报告的行号错误)
- ⚠️ **影响Presentation** (观众看到行号不匹配会困惑)

---

## 验证 (Verification)

让我们手动验证:

**源文件行7:**
```
7: y := n;
```

**Scanner输出:**
```
Token(type='var', value='y', line=3, column=0)
```

**计算:**
- 原始文件: 7行
- 注释块: 5行 (lines 1-5)
- 空行: 1行 (line 6)
- **差异**: 7 - 5 + 1 = 3? ❌ 不对

实际应该是:
- Scanner看到第1行 `{-`
- Scanner匹配到第5行结束 `-}`
- 但line_num可能因为注释块处理而跳到3
- 所以 `y := n;` 显示为line 3

---

## 总结 (Summary)

### 问题 (Problem):
✅ Scanner正确识别了所有tokens
❌ **行号计算不一致**

### 原因 (Reason):
- 注释块 `{-...-}` 作为一个整体被处理
- 注释中的换行符被消耗但没有被`line_num`计数
- 导致后续token的行号比实际文件行号小

### 影响 (Impact):
- ⚠️ 错误报告中的行号不准确
- ✅ 功能不受影响（生成的代码正确）
- ⚠️ 用户体验受影响

### 建议 (Recommendation):
修改 `scanner.py` 在忽略注释时正确计算行号：
```python
elif kind == 'ignore':
    newlines = value.count('\n')
    if newlines > 0:
        line_num += newlines
        line_start = mo.end()
    continue
```

这样可以确保行号与实际文件行号一致。

