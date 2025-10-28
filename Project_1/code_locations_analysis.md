# 相关代码位置 / Code Locations

## 📍 关键代码位置 / Key Code Locations

---

## 1️⃣ parser.py - Lines 226-236

**被注释掉的代码**（原本的解包逻辑）：

```python
# Lines 226-236
# If the supposed sequence actually consisted of just a single
# statement, treat it as a statement instead of a sequence
# TEMP rethinking the block commented-out below because
# causing some issues when generating the risc-v code
# from the AST
# if len(pt_statement_block) == 1:
#     # return just the instruction instead of a list
#     pt_statement_block = pt_statement_block[0]
# if len(ast_statement_block) == 1:
#     ast_statement_block = ast_statement_block[0]
return (pt_statement_block, ast_statement_block)
```

**当前实现**：总是返回列表，即使只有一个元素

---

## 2️⃣ parser.py - Lines 313-352

**parse_if_stmt() 函数**：

```python
def parse_if_stmt(self):
    # Line 327
    self.consume(IF)
    pt_condition, ast_condition = self.bool_expr() 
    self.consume(THEN)
    
    # Line 333 - 调用statement_seq()返回列表
    pt_true_block, ast_true_block = self.statement_seq()
    
    self.consume(ELSE)
    
    # Line 338 - 调用statement_seq()返回列表
    pt_else_block, ast_else_block = self.statement_seq()
    
    self.consume(FI)
    
    # Line 346-351 - 构建AST
    pt_result = (IF, pt_condition, THEN, pt_true_block,
                 ELSE, pt_else_block, FI)
    if isinstance(ast_else_block, list) and len(ast_else_block)==0:
        ast_result = (IF, ast_condition, ast_true_block)
    else:
        ast_result = (IF, ast_condition, ast_true_block, ast_else_block)
    return (pt_result, ast_result)
```

**关键**：
- Line 333: `ast_true_block = self.statement_seq()` ← 返回列表
- Line 338: `ast_else_block = self.statement_seq()` ← 返回列表
- Line 351: `ast_result = (IF, ast_condition, ast_true_block, ast_else_block)`

---

## 3️⃣ parser.py - Lines 166-236

**statement_seq() 函数**（核心逻辑）：

```python
def statement_seq(self):
    '''
    Parsing a block or sequence of statements or commands
    '''
    statement_block = []
    pt_statement_block = []
    ast_statement_block = []
    
    # Line 191-198 - 处理第一个语句
    pt_stmt, ast_stmt = self.statement()
    if pt_stmt:
        pt_statement_block.append(pt_stmt)
        if ast_stmt != (SKIP,):
            ast_statement_block.append(ast_stmt)
    
    # Line 208-224 - 处理后续语句（如果有多个）
    while self.peek(SEQ):
        self.consume(SEQ)
        pt_stmt, ast_stmt = self.statement()
        if pt_stmt:
            pt_statement_block.append(pt_stmt)
            if ast_stmt != (SKIP,):
                ast_statement_block.append(ast_stmt)
    
    # Line 226-236 - 返回（解包代码被注释掉）
    # if len(pt_statement_block) == 1:
    #     pt_statement_block = pt_statement_block[0]
    # if len(ast_statement_block) == 1:
    #     ast_statement_block = ast_statement_block[0]
    return (pt_statement_block, ast_statement_block)
```

**返回**：总是返回列表 `[stmt]` 或 `[stmt1, stmt2, ...]`

---

## 4️⃣ parser.py - Line 47

**SEQ 定义**：

```python
SEQ = "seq"
```

**SEQ符号**：用于分隔多个语句，例如 `x := 0; y := 1`

---

## 📊 当前AST结构 / Current AST Structure

### **单个语句的IF**：

```python
# Source:
if x > 0 then
  x := 0
fi

# Current AST:
(
  IF,           # IF节点
  (>, x, 0),    # 条件
  [("=", x, 0)] # then_block：是列表！
)
```

### **多个语句的IF**：

```python
# Source:
if x > 0 then
  x := 0;
  y := 1
fi

# Current AST:
(
  IF,                    # IF节点
  (>, x, 0),             # 条件
  [("=", x, 0), ("=", y, 1)]  # then_block：也是列表！
)
```

**关键**：无论单个还是多个语句，都返回列表！

---

## 🔍 问题所在 / The Issue

老师提到：
> "目前我们的结构是：这条赋值语句是 seq 节点的子节点，而 seq 节点又是 IF 节点的子节点"

但实际上**当前代码没有这样的结构**！

### **当前结构**（正确）：
```
IF
├─ condition
└─ then_block: [stmt]  ← 直接是列表，没有SEQ节点
```

### **老师担心的结构**（不存在）：
```
IF
└─ SEQ  ← 这个节点不存在！
    └─ stmt
```

---

## ✅ 确认 / Confirmation

**当前实现**：
- ✅ then_block 直接是列表 `[stmt]`
- ✅ 没有SEQ节点包装
- ✅ 单个语句和多语句结构一致

**被注释掉的代码**（Line 231-235）：
- 如果取消注释，会把单个语句解包
- 但会导致RISC-V生成问题（见Line 229注释）
- **所以保持注释掉是正确的**

---

## 📋 总结 / Summary

| 项目 | 位置 |
|------|------|
| **解包逻辑** | parser.py Lines 231-235（注释掉） |
| **IF解析** | parser.py Lines 313-352 |
| **statement_seq()** | parser.py Lines 166-236 |
| **返回逻辑** | parser.py Line 236 |

**当前行为**：总是返回列表，即使只有一个元素
**正确性**：✅ 这是正确的实现



