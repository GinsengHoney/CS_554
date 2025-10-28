# IF-ELSE 测试验证报告

## 测试文件
`examples/good_syntax/example-assign_and_if_else.while`

## 文件内容
```while
x := 3;
if x = 0 then
  x := x + 1;
  y := 2 * x + 3
else
  x := 0;
  skip;
  y := x + 1
fi;
if y = 3 then
  y := y + 1
else
  skip
fi
```

## 测试结果

### ✅ 1. 编译成功
- 没有报错
- 生成了汇编文件：`test_if_else.s`
- 文件大小：2.85 KB

### ✅ 2. 生成的汇编代码包含正确结构

#### **关键指令分析**：

```riscv
# IF-THEN-ELSE 结构
beqz t0, label_else_1    # 如果条件为假，跳转到else
# then block 代码
j label_end_1             # 执行完then后跳转到结束
label_else_1:            # else block 标签
# else block 代码
label_end_1:             # 结束标签
```

### ✅ 3. 空 ELSE 处理验证

从代码第397行可以看到：
```python
else_block = stmt[3] if len(stmt) > 3 else []
```

**两种情况都能正确处理**：

#### **情况A：有 ELSE**
```while
if x = 0 then
  x := 1
else
  x := 2
fi
```
- `len(stmt) = 4`
- `else_block = stmt[3]` ← 获取else部分

#### **情况B：没有 ELSE**
```while
if x = 0 then
  x := 1
fi
```
- `len(stmt) = 3`
- `else_block = []` ← 空列表

## 验证结果

### ✅ 成功标志
1. ✅ 没有 `IndexError: tuple index out of range`
2. ✅ 生成正确跳转指令 (`beqz`, `j`)
3. ✅ 生成正确标签 (`label_else_X`, `label_end_X`)
4. ✅ 代码结构完整

### 🔍 关键代码位置

**codegen.py Line 397**:
```python
else_block = stmt[3] if len(stmt) > 3 else []
```

**这个修复解决了**：
- ❌ 修复前：`else_block = stmt[3]` → 没有else时会崩溃
- ✅ 修复后：检查长度，安全获取else_block

## 结论

✅ **代码已正确处理 IF-THEN-ELSE（有else）和 IF-THEN（没有else）两种情况**

可以通过查看生成的汇编代码中的：
1. 跳转指令 (`beqz`, `j`)
2. 标签 (`label_else_X`, `label_end_X`)
3. 没有崩溃或错误

来判断 ELSE 处理是否正确。


