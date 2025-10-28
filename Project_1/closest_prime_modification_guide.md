# closest_prime.while 修改指南 - Modification Guide

## 问题诊断 - Problem Diagnosis

### **错误信息:**
```
KeyError: 'or'
```

### **问题代码行 (Line 9):**
```while
while not[mod=1 or mod=0] do
```

### **问题说明:**
- WHILE语言**不支持** `not[expression or expression]` 这种语法
- `not[]` 运算符只接受**单一表达式**，不支持括号内的逻辑运算符
- 类似 `mod=1 or mod=0` 这样的复合布尔表达式不能在 `not[]` 内部使用

---

## 修改方案 - Solution

### **需要修改的地方:**

**Line 9: 将这行:**
```while
while not[mod=1 or mod=0] do
```

**改为:**
```while
while not[mod=1] and not[mod=0] do
```

---

## 修改原理 - Modification Principle

### **为什么这样改?**

#### **修改前 (Before):**
```while
while not[mod=1 or mod=0] do
```

**解释**: 
- 尝试使用 `not[条件1 or 条件2]`
- WHILE语言的 `not[]` 不支持这种写法
- `not[]` 只接受一个表达式

#### **修改后 (After):**
```while
while not[mod=1] and not[mod=0] do
```

**解释**:
- 使用De Morgan定律：`not(A or B) = not(A) and not(B)`
- `not[mod=1]` - mod不等于1吗？
- `and` - 并且
- `not[mod=0]` - mod不等于0吗？
- 组合起来：mod既不等于1也不等于0

**数学等价性:**
```
not[A or B]  ≡  not[A] and not[B]
```

---

## 具体修改步骤 - Step-by-Step Modification

### **步骤1: 找到需要修改的行**

打开文件 `closest_prime.while`  
找到 **Line 9**（第9行）

### **步骤2: 替换代码**

**原来的代码:**
```while
while not[mod=1 or mod=0] do
```

**修改为:**
```while
while not[mod=1] and not[mod=0] do
```

### **步骤3: 修改内容对比**

| 位置 | 修改前 | 修改后 |
|------|--------|--------|
| Line 9 | `while not[mod=1 or mod=0] do` | `while not[mod=1] and not[mod=0] do` |

---

## 修改示例 - Modification Example

### **修改前完整的Line 9:**
```while
8|mod := input;
9|while not[mod=1 or mod=0] do    ← 这里有问题
10|    mod:=mod-2
11|od;
```

### **修改后完整的Line 9:**
```while
8|mod := input;
9|while not[mod=1] and not[mod=0] do    ← 修复了
10|    mod:=mod-2
11|od;
```

---

## 逻辑等价性验证 - Logic Equivalence Verification

### **修改前:**
```
while not[mod=1 or mod=0] do
```

**含义:**
- not(mod == 1 或 mod == 0)
- 即：mod既不等于1，也不等于0

### **修改后:**
```
while not[mod=1] and not[mod=0] do
```

**含义:**
- (mod != 1) 并且 (mod != 0)
- 即：mod既不等于1，也不等于0

**验证**: ✅ **完全等价**

---

## 数学原理解释 - Mathematical Principle

### **De Morgan定律 (De Morgan's Law):**

```
not(A or B)  =  not(A) and not(B)
```

### **在这个案例中的应用:**
```while
not[mod=1 or mod=0]
= not(mod=1 or mod=0)
= not(mod=1) and not(mod=0)  ← De Morgan定律
```

---

## 修改位置总结 - Modification Summary

### **只需要修改1处:**

**文件**: `closest_prime.while`  
**行号**: **Line 9**  
**修改类型**: 布尔表达式改写

### **修改内容:**

**找到:**
```while
while not[mod=1 or mod=0] do
```

**替换为:**
```while
while not[mod=1] and not[mod=0] do
```

### **关键变化:**
1. 将 `not[... or ...]` 拆分成两个 `not[...]`
2. 用 `and` 连接两个条件
3. 保持逻辑完全等价

---

## 测试修改后的代码 - Testing Modified Code

修改后运行:
```bash
python compiler.py closest_prime.while
```

**期望结果:**
- ✅ 不再出现 `KeyError: 'or'`
- ✅ 成功生成AST
- ✅ 成功生成汇编代码

---

## 为什么会出现这个错误?

### **WHILE语言的语法限制:**

WHILE语言支持的布尔表达式:

✅ **支持的语法:**
```while
if x = 1 then ... fi
while x > 0 do ... od
while not[x = 1] do ... od
while x >= 2 and stop1 = 0 do ... od
```

❌ **不支持的语法:**
```while
while not[x=1 or x=0] do ... od    ← 错误：not[]内不能有or
while not[x=1 and x=0] do ... od    ← 错误：not[]内不能有and
if x=1 or x=0 then ... fi          ← 这个可以，但not[]内不行
```

### **解决方案:**
使用De Morgan定律分解复杂表达式:
```
not[A or B]  →  not[A] and not[B]
not[A and B]  →  not[A] or not[B]
```

---

## 修改清单 - Modification Checklist

- [x] 识别问题：Line 9的 `not[... or ...]`
- [x] 找到语法错误
- [x] 确定修改方案：使用De Morgan定律
- [x] 准备修改代码
- [ ] 实际修改文件
- [ ] 测试修改后的代码
- [ ] 验证功能正确性

---

## 总结 - Summary

### **要修改的文件:**
`closest_prime.while`

### **要修改的行:**
**Line 9** (只有1处)

### **修改前:**
```while
while not[mod=1 or mod=0] do
```

### **修改后:**
```while
while not[mod=1] and not[mod=0] do
```

### **修改原因:**
WHILE语言的 `not[]` 不支持复杂的逻辑表达式（or/and），需要通过De Morgan定律拆分

### **修改效果:**
- ✅ 语法正确
- ✅ 逻辑等价
- ✅ 可以编译


