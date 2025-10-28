# RISC-V Code Generator Presentation Guide | RISC-V 代码生成器演示指南

## Presentation Structure | 演示结构

### 1. Introduction & Overview | 介绍与概览

**English:**
- **Title**: "RISC-V Code Generator: From AST to Assembly"
- **Purpose**: Transform Abstract Syntax Tree into executable RISC-V assembly code
- **Key Innovation**: Register-based allocation strategy vs. traditional stack machine
- **Target**: Compiler backend for simple imperative language

**中文:**
- **标题**: "RISC-V 代码生成器：从抽象语法树到汇编代码"
- **目的**: 将抽象语法树转换为可执行的 RISC-V 汇编代码
- **核心创新**: 基于寄存器的分配策略 vs 传统栈机模型
- **目标**: 简单命令式语言的编译器后端

---

### 2. Architecture Overview | 架构概览

**English:**
- **Input**: AST from parser (list of statement tuples)
- **Output**: RISC-V assembly text
- **Core Components**:
  - Register allocation manager
  - Expression evaluator
  - Control flow generator
  - Memory management

**中文:**
- **输入**: 来自解析器的 AST（语句元组列表）
- **输出**: RISC-V 汇编文本
- **核心组件**:
  - 寄存器分配管理器
  - 表达式求值器
  - 控制流生成器
  - 内存管理

**Key Code Reference:**
```python
def generate(self, ast: List[Any]) -> str:
    self._collect_variables(ast)
    self._emit_function_prologue()
    for stmt in ast:
        self._generate_statement(stmt)
    self._emit_function_epilogue()
    return "\n".join(self.code)
```

---

### 3. Register Allocation Strategy | 寄存器分配策略

**English:**
- **Linear Allocation**: x8 → x15 (t0-t6 registers)
- **Spill Strategy**: Memory slots when registers exhausted
- **Variable Mapping**: Direct register assignment for active variables
- **Memory Model**: Array-based storage with 8-byte offsets

**中文:**
- **线性分配**: x8 → x15 (t0-t6 寄存器)
- **溢出策略**: 寄存器用尽时使用内存槽位
- **变量映射**: 活跃变量直接分配寄存器
- **内存模型**: 基于数组的存储，8字节偏移

**Key Code Reference:**
```python
def _get_register(self, var_name):
    if var_name not in self.var_map:
        if self.next_reg <= 15:  # Use t0-t6 registers
            reg_name = f"x{self.next_reg}"
            self.var_map[var_name] = reg_name
            self.next_reg += 1
        else:
            # Use memory when registers are insufficient
            self.var_map[var_name] = f"mem_{var_name}"
            self.memory_offset += 8
    return self.var_map[var_name]
```

---

### 4. Expression Code Generation | 表达式代码生成

**English:**
- **Arithmetic Operations**: `add`, `sub`, `mul` instructions
- **Relational Operations**: `slt`, `seqz`, `xori` combinations
- **Boolean Logic**: `and`, `or`, `seqz` for NOT
- **Memory Access**: `ld`/`sd` for spilled variables

**中文:**
- **算术运算**: `add`, `sub`, `mul` 指令
- **关系运算**: `slt`, `seqz`, `xori` 组合
- **布尔逻辑**: `and`, `or`, `seqz` 实现非运算
- **内存访问**: 溢出变量的 `ld`/`sd` 操作

**Key Code Reference:**
```python
elif expr[0] == "add":
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    add {result_reg}, {left_reg}, {right_reg}")
    return result_reg
```

---

### 5. Control Flow Generation | 控制流生成

**English:**
- **If-Else Statements**: Conditional jumps with labels
- **While Loops**: Loop labels and conditional exits
- **Label Management**: Unique label generation
- **Branch Strategy**: Branch-on-zero pattern

**中文:**
- **If-Else 语句**: 带标签的条件跳转
- **While 循环**: 循环标签和条件退出
- **标签管理**: 唯一标签生成
- **分支策略**: 基于零的分支模式

**Key Code Reference:**
```python
def _generate_while_statement(self, stmt):
    condition = stmt[1]
    body = stmt[2]
    loop_label = self._new_label()
    end_label = self._new_label()
    
    self.gen(f"{loop_label}:")
    condition_reg = self._generate_expression(condition)
    self.gen(f"    beqz {condition_reg}, {end_label}")
    # Loop body generation
    for stmt in body:
        self._generate_statement(stmt)
    self.gen(f"    j {loop_label}")
    self.gen(f"{end_label}:")
```

---

### 6. Function Structure | 函数结构

**English:**
- **Prologue**: Stack frame setup, register saving
- **Epilogue**: Stack restoration, return
- **Calling Convention**: Standard RISC-V ABI compliance
- **Memory Layout**: Variable array pointer in a1

**中文:**
- **前序**: 栈帧建立，寄存器保存
- **后序**: 栈恢复，返回
- **调用约定**: 符合标准 RISC-V ABI
- **内存布局**: 变量数组指针在 a1

**Key Code Reference:**
```python
def _emit_function_prologue(self):
    self.gen(".text")
    self.gen(".globl generated_function")
    self.gen("generated_function:")
    self.gen("    # Function prologue")
    self.gen("    addi sp, sp, -16")
    self.gen("    sd ra, 8(sp)")
    self.gen("    sd fp, 0(sp)")
    self.gen("    addi fp, sp, 16")
    self.gen("    # Variable array pointer in a1")
```

---

### 7. Live Demo Examples | 现场演示示例

**English:**
- **Simple Assignment**: `x := 3`
- **Arithmetic Expression**: `y := 2 * x + 1`
- **Conditional Statement**: `if x > 0 then y := 1 else y := 0`
- **Loop Example**: `while n > 0 do n := n - 1`

**中文:**
- **简单赋值**: `x := 3`
- **算术表达式**: `y := 2 * x + 1`
- **条件语句**: `if x > 0 then y := 1 else y := 0`
- **循环示例**: `while n > 0 do n := n - 1`

**Demo Code:**
```python
# Example: x := 3
# Generated Assembly:
li x8, 3
mv x9, x8
```

---

### 8. Performance Advantages | 性能优势

**English:**
- **Register Efficiency**: Direct register operations vs. stack pushes/pops
- **Memory Access**: Reduced memory traffic for active variables
- **Instruction Count**: Fewer instructions per operation
- **Cache Performance**: Better locality for register-bound variables

**中文:**
- **寄存器效率**: 直接寄存器操作 vs 栈的压入/弹出
- **内存访问**: 活跃变量的内存流量减少
- **指令数量**: 每个操作的指令更少
- **缓存性能**: 寄存器绑定变量的局部性更好

---

### 9. Design Decisions | 设计决策

**English:**
- **Why Register Allocation**: Performance over simplicity
- **Why x8-x15**: Standard temporary register range
- **Why Memory Spill**: Handle complex programs with many variables
- **Why Branch-on-Zero**: RISC-V standard conditional pattern

**中文:**
- **为什么寄存器分配**: 性能优于简单性
- **为什么 x8-x15**: 标准临时寄存器范围
- **为什么内存溢出**: 处理变量众多的复杂程序
- **为什么基于零分支**: RISC-V 标准条件模式

---

### 10. Future Improvements | 未来改进

**English:**
- **Graph Coloring**: More sophisticated register allocation
- **Instruction Scheduling**: Pipeline optimization
- **Dead Code Elimination**: Remove unused computations
- **Constant Folding**: Compile-time optimizations

**中文:**
- **图着色**: 更复杂的寄存器分配
- **指令调度**: 流水线优化
- **死代码消除**: 移除未使用的计算
- **常量折叠**: 编译时优化

---

## Presentation Tips | 演示技巧

### Visual Aids | 视觉辅助

**English:**
- **Code Flow Diagram**: Show AST → Assembly transformation
- **Register Allocation Table**: Visualize variable-to-register mapping
- **Memory Layout**: Show stack frame and variable array
- **Live Coding**: Demonstrate with real examples

**中文:**
- **代码流程图**: 展示 AST → 汇编的转换过程
- **寄存器分配表**: 可视化变量到寄存器的映射
- **内存布局图**: 展示栈帧和变量数组
- **现场编程**: 用真实示例演示

### Key Messages | 关键信息

**English:**
1. **Innovation**: Register-based approach vs. stack machine
2. **Efficiency**: Better performance through direct register operations
3. **Scalability**: Handles complex programs with memory spill
4. **Standards**: Compliant with RISC-V architecture

**中文:**
1. **创新**: 基于寄存器的方法 vs 栈机模型
2. **效率**: 通过直接寄存器操作获得更好性能
3. **可扩展性**: 通过内存溢出处理复杂程序
4. **标准**: 符合 RISC-V 架构规范

---

## Q&A Preparation | 问答准备

### Common Questions | 常见问题

**English:**
- **Q**: Why not use a stack machine?
- **A**: Register allocation provides better performance for most operations
- **Q**: How do you handle register conflicts?
- **A**: Spill to memory slots with 8-byte offsets
- **Q**: What about function calls?
- **A**: Standard RISC-V calling convention with stack frame

**中文:**
- **问**: 为什么不使用栈机？
- **答**: 寄存器分配为大多数操作提供更好的性能
- **问**: 如何处理寄存器冲突？
- **答**: 溢出到内存槽位，使用8字节偏移
- **问**: 函数调用如何处理？
- **答**: 使用标准 RISC-V 调用约定和栈帧

### Technical Deep Dive | 技术深入

**English:**
- **Register Allocation Algorithm**: Linear scan with spill
- **Memory Management**: Array-based with fixed offsets
- **Control Flow**: Label-based jumps
- **Expression Evaluation**: Recursive tree traversal

**中文:**
- **寄存器分配算法**: 线性扫描与溢出
- **内存管理**: 基于数组的固定偏移
- **控制流**: 基于标签的跳转
- **表达式求值**: 递归树遍历

---

## Conclusion | 结论

**English:**
- **Achievement**: Successfully implemented register-based code generator
- **Impact**: Improved performance over stack-based approach
- **Learning**: Deep understanding of compiler backend design
- **Future**: Foundation for advanced optimizations

**中文:**
- **成就**: 成功实现基于寄存器的代码生成器
- **影响**: 相比基于栈的方法性能提升
- **学习**: 深入理解编译器后端设计
- **未来**: 为高级优化奠定基础
