## RISC-V Code Generator Design Guide | RISC-V 代码生成器设计说明

This document explains the structure, responsibilities, and implementation details of `RISC_V_CodeGenerator` in `codegen.py`, with bilingual English/Chinese descriptions and inline code references.

---

### Overview | 概览

- English: `RISC_V_CodeGenerator` translates the parser-produced AST into RISC-V assembly. It uses a simple register allocation strategy (prefer x8–x15; spill to memory if needed), emits a standard function prologue/epilogue, and generates code for assignments, expressions, if/else, and while.
- 中文: `RISC_V_CodeGenerator` 将解析器生成的 AST 翻译为 RISC-V 汇编。采用简易的寄存器分配策略（优先使用 x8–x15，若不足则溢出到内存），生成标准的函数前/后序，并为赋值、表达式、if/else 和 while 生成代码。

```1:18:codegen.py
from typing import List, Any

class RISC_V_CodeGenerator:
    """
    RISC-V Code Generator
    Uses register allocation strategy instead of stack machine model
    """
    
    def __init__(self):
        """
        Initialize RISC-V code generator
        """
        self.code = []
        self.var_map = {}  # Map variable names to registers or memory locations
        self.next_reg = 8  # Start using registers from x8 (t0-t6)
        self.label_counter = 0
        self.variables = []  # List of all variables
        self.memory_offset = 0  # Memory offset counter
```

---

### Constructor: __init__ | 构造函数

- English: Initializes code buffer, variable-to-location mapping, next free register index, label counter, discovered variables, and a memory offset counter for spills.
- 中文: 初始化代码缓冲区、变量到位置（寄存器/内存）的映射、下一个可用寄存器索引、标签计数器、变量集合，以及用于溢出时的内存偏移计数器。

```9:18:codegen.py
def __init__(self):
    """
    Initialize RISC-V code generator
    """
    self.code = []
    self.var_map = {}  # Map variable names to registers or memory locations
    self.next_reg = 8  # Start using registers from x8 (t0-t6)
    self.label_counter = 0
    self.variables = []  # List of all variables
    self.memory_offset = 0  # Memory offset counter
```

---

### _get_register | 寄存器分配

- English: Returns the assigned register for a variable; allocates new register if needed. Falls back to a memory “slot” once registers x8–x15 are exhausted.
- 中文: 返回变量的已分配寄存器；若未分配则进行分配。当 x8–x15 用尽时，回退到使用内存“槽位”。

```20:34:codegen.py
def _get_register(self, var_name):
    """
    Allocate register for variable
    """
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

### gen | 指令收集

- English: Appends a single assembly instruction line to the code buffer.
- 中文: 将一条汇编指令追加到代码缓冲区。

```36:41:codegen.py
def gen(self, instruction):
    """
    Add instruction to code list
    """
    self.code.append(instruction)
```

---

### generate | 入口：生成整个函数

- English: Orchestrates full code generation: collects variables, emits prologue, walks the AST statements, emits epilogue, and returns the final assembly string.
- 中文: 完整的代码生成入口：收集变量，输出函数前序，遍历 AST 语句生成对应代码，输出函数后序，并返回最终汇编文本。

```42:53:codegen.py
def generate(self, ast: List[Any]) -> str:
    """
    Main code generation function
    """
    self._collect_variables(ast)
    self._emit_function_prologue()
    
    for stmt in ast:
        self._generate_statement(stmt)
    self._emit_function_epilogue()
    
    return "\n".join(self.code)
```

---

### _collect_variables | 变量收集

- English: Traverses the AST to gather all variable identifiers. This determines fixed memory offsets if spilling is needed.
- 中文: 遍历 AST 收集所有变量标识符。当需要溢出到内存时，用于确定每个变量的固定偏移。

```55:83:codegen.py
def _collect_variables(self, ast: List[Any]):
    """
    Collect all variables from AST
    """
    def collect_from_node(node):
        if isinstance(node, tuple):
            if node[0] == "var":
                if node[1] not in self.variables:
                    self.variables.append(node[1])
            elif node[0] == "assign":
                collect_from_node(node[1])
                collect_from_node(node[2])
            elif node[0] in ["if", "while"]:
                collect_from_node(node[1])
                for stmt in node[2]:
                    collect_from_node(stmt)
            elif node[0] in ["add", "sub", "mult", "and", "or", "not"]:
                collect_from_node(node[1])
                if len(node) > 2:
                    collect_from_node(node[2])
            elif node[0] in ["=", "<", "<=", ">", ">="]:
                collect_from_node(node[1])
                collect_from_node(node[2])
    
    for stmt in ast:
        collect_from_node(stmt)
    
    self.variables.sort()
```

---

### Function Prologue/Epilogue | 函数前/后序

- English: Emits a standard callable function skeleton: set up stack frame and restore on return. Assumes variable array pointer is in a1 (memory model hook).
- 中文: 输出可调用函数的标准框架：建立并恢复栈帧。假设变量数组指针位于 a1（用于内存模型的对接）。

```84:98:codegen.py
def _emit_function_prologue(self):
    """
    Generate function prologue
    """
    self.gen(".text")
    self.gen(".globl generated_function")
    self.gen("generated_function:")
    self.gen("    # Function prologue")
    self.gen("    addi sp, sp, -16")
    self.gen("    sd ra, 8(sp)")
    self.gen("    sd fp, 0(sp)")
    self.gen("    addi fp, sp, 16")
    self.gen("    # Variable array pointer in a1")
    self.gen("")
```

```99:108:codegen.py
def _emit_function_epilogue(self):
    """
    Generate function epilogue
    """
    self.gen("    # Function epilogue")
    self.gen("    ld ra, 8(sp)")
    self.gen("    ld fp, 0(sp)")
    self.gen("    addi sp, sp, 16")
    self.gen("    ret")
    self.gen("")
```

---

### _generate_statement | 语句分派

- English: Dispatches a statement node to the appropriate code generator by tag: `assign`, `if`, `while`, `skip`.
- 中文: 根据节点类型分派到对应的语句生成器：`assign`、`if`、`while`、`skip`。

```110:121:codegen.py
def _generate_statement(self, stmt):
    """
    Generate statement code
    """
    if stmt[0] == "assign":
        self._generate_assignment(stmt)
    elif stmt[0] == "if":
        self._generate_if_statement(stmt)
    elif stmt[0] == "while":
        self._generate_while_statement(stmt)
    elif stmt[0] == "skip":
        pass
```

---

### _generate_assignment | 赋值

- English: Generates code for `var := expr`. Expression result goes to a temp register; then either moved into a register-bound var or stored to memory at its slot offset.
- 中文: 为 `var := expr` 生成代码。表达式结果先放入临时寄存器；随后若该变量映射为寄存器则 `mv`，否则按其偏移 `sd` 到内存。

```123:136:codegen.py
def _generate_assignment(self, stmt):
    """
    Generate assignment statement code
    """
    var_name = stmt[1][1]
    expr = stmt[2]
    result_reg = self._generate_expression(expr)
    var_reg = self._get_register(var_name)
    if var_reg.startswith("mem_"):
        var_offset = self.variables.index(var_name) * 8
        self.gen(f"    sd {result_reg}, {var_offset}(a1)")
    else:
        self.gen(f"    mv {var_reg}, {result_reg}")
```

---

### _generate_expression | 表达式

- English: Handles literals, variables, arithmetic ops, relational ops, and boolean ops. Returns a register holding the result. Loads/stores are inserted if variable is memory-backed.
- 中文: 处理字面量、变量、算术、关系和布尔运算，返回保存结果的寄存器。若变量驻留内存，则插入 `ld`/`sd`。

整数常量与变量访问：

```141:158:codegen.py
if expr[0] == "int":
    value = expr[1]
    temp_reg = self._get_temp_register()
    self.gen(f"    li {temp_reg}, {value}")
    return temp_reg
elif expr[0] == "var":
    var_name = expr[1]
    var_reg = self._get_register(var_name)
    if var_reg.startswith("mem_"):
        # Load from memory
        var_offset = self.variables.index(var_name) * 8
        temp_reg = self._get_temp_register()
        self.gen(f"    ld {temp_reg}, {var_offset}(a1)")
        return temp_reg
    else:
        # Get from register
        return var_reg
```

算术运算：

```158:178:codegen.py
elif expr[0] == "add":
    # Addition
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    add {result_reg}, {left_reg}, {right_reg}")
    return result_reg
elif expr[0] == "sub":
    # Subtraction
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    sub {result_reg}, {left_reg}, {right_reg}")
    return result_reg
elif expr[0] == "mult":
    # Multiplication
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    mul {result_reg}, {left_reg}, {right_reg}")
    return result_reg
```

关系与布尔：

```179:242:codegen.py
elif expr[0] == "=":
    # Equality comparison
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    sub {result_reg}, {left_reg}, {right_reg}")
    self.gen(f"    seqz {result_reg}, {result_reg}")
    return result_reg
elif expr[0] == "<":
    # Less than comparison
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    slt {result_reg}, {left_reg}, {right_reg}")
    return result_reg
elif expr[0] == "<=":
    # Less than or equal comparison
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    slt {result_reg}, {right_reg}, {left_reg}")
    self.gen(f"    xori {result_reg}, {result_reg}, 1")
    return result_reg
elif expr[0] == ">":
    # Greater than comparison
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    slt {result_reg}, {right_reg}, {left_reg}")
    return result_reg
elif expr[0] == ">=":
    # Greater than or equal comparison
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    slt {result_reg}, {left_reg}, {right_reg}")
    self.gen(f"    xori {result_reg}, {result_reg}, 1")
    return result_reg
elif expr[0] in ["true", "false"]:
    # Boolean constant
    value = 1 if expr[0] == "true" else 0
    temp_reg = self._get_temp_register()
    self.gen(f"    li {temp_reg}, {value}")
    return temp_reg
elif expr[0] == "and":
    # Logical AND
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    and {result_reg}, {left_reg}, {right_reg}")
    return result_reg
elif expr[0] == "or":
    # Logical OR
    left_reg = self._generate_expression(expr[1])
    right_reg = self._generate_expression(expr[2])
    result_reg = self._get_temp_register()
    self.gen(f"    or {result_reg}, {left_reg}, {right_reg}")
    return result_reg
elif expr[0] == "not":
    # Logical NOT
    operand_reg = self._generate_expression(expr[1])
    result_reg = self._get_temp_register()
    self.gen(f"    seqz {result_reg}, {operand_reg}")
    return result_reg
```

---

### _get_temp_register | 临时寄存器分配

- English: Allocates a temporary register for intermediate results. Prefers x8–x15 and falls back to `a0` as a scratch register if exhausted.
- 中文: 为中间结果分配临时寄存器。优先 x8–x15；若耗尽则回退到 `a0` 作为临时工作寄存器。

```244:254:codegen.py
def _get_temp_register(self):
    """
    Get temporary register
    """
    if self.next_reg <= 15:
        reg_name = f"x{self.next_reg}"
        self.next_reg += 1
        return reg_name
    else:
        return "a0"
```

---

### _generate_if_statement | if 语句

- English: Generates conditional jump using computed condition register. Emits labels for else and end blocks; sequentially generates true and else branches.
- 中文: 使用计算得到的条件寄存器生成条件跳转。生成 `else` 与 `end` 标签，并顺序输出真分支及 else 分支。

```255:280:codegen.py
def _generate_if_statement(self, stmt):
    """
    Generate if statement code
    """
    condition = stmt[1]
    true_block = stmt[2]
    else_block = stmt[3]
    condition_reg = self._generate_expression(condition)

    else_label = self._new_label()
    end_label = self._new_label()
    self.gen(f"    beqz {condition_reg}, {else_label}")
    self.gen("")

    for stmt in true_block:
        self._generate_statement(stmt)
    
    self.gen(f"    j {end_label}")
    self.gen(f"{else_label}:")
    self.gen("")

    for stmt in else_block:
        self._generate_statement(stmt)
    
    self.gen(f"{end_label}:")
    self.gen("")
```

---

### _generate_while_statement | while 语句

- English: Emits a loop label and an end label. Evaluates the condition at the top; if false, jumps to end. Otherwise emits loop body and jumps back.
- 中文: 输出循环与结束标签。顶部计算循环条件；若为假则跳转到结束；否则输出循环体并跳回循环开始。

```282:306:codegen.py
def _generate_while_statement(self, stmt):
    """
    Generate while statement code
    """
    condition = stmt[1]
    body = stmt[2]

    loop_label = self._new_label()
    end_label = self._new_label()
    
    self.gen(f"{loop_label}:")
    self.gen("")
    
    # Generate condition code
    condition_reg = self._generate_expression(condition)
    # Conditional jump
    self.gen(f"    beqz {condition_reg}, {end_label}")
    self.gen("")
    # Loop body
    for stmt in body:
        self._generate_statement(stmt)
    
    self.gen(f"    j {loop_label}")
    self.gen(f"{end_label}:")
    self.gen("")
```

---

### _new_label | 标签生成

- English: Monotonically generates unique labels like `label_1`, `label_2`, etc., used by control-flow constructs.
- 中文: 生成单调递增的唯一标签，如 `label_1`、`label_2`，供控制流使用。

```308:314:codegen.py
def _new_label(self):
    """
    Generate new label
    """
    self.label_counter += 1
    return f"label_{self.label_counter}"
```

---

### Design Notes | 设计说明

- English:
  - Register Strategy: Simple linear allocation from x8 upwards; falls back to memory slots indexed by variable order.
  - Memory Model: Assumes `a1` points to a contiguous “variable array”; loads/stores use `8 * index` byte offsets.
  - Boolean Conventions: 1 for true, 0 for false; uses `seqz`, `slt`, and `xori` to synthesize comparisons.
  - Control Flow: Branch-on-zero pattern with explicit labels for clarity and compatibility.
- 中文:
  - 寄存器策略：从 x8 线性分配；不足时按变量顺序落盘到内存。
  - 内存模型：假设 `a1` 指向连续的“变量数组”；按 `8 * index` 的字节偏移进行读写。
  - 布尔约定：真为 1，假为 0；通过 `seqz`、`slt`、`xori` 组合实现比较。
  - 控制流：采用“为零则跳转”的分支模式，显式标签清晰且兼容性好。



