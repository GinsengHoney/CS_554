# Project 1 Progress Report - 项目1进度报告
## Assignment Requirements - 作业要求
## Current Status - 当前状态

---

## Task Breakdown - 任务分解

### **Task 1: Concrete Syntax Definition - 具体语法定义**
**Status: ✅ Completed - 已完成**

**Requirements (要求):**
- Formally define the concrete syntax of the WHILE language
- 正式定义WHILE语言的具体语法

**Completed (已完成):**
- ✅ Defined in `scanner.py` with token patterns
- ✅ Defined in `parser.py` with grammar rules
- ✅ Supports all required operators and keywords

**Files (文件):**
- `scanner.py` - Token definitions
- `parser.py` - Grammar rules

---

### **Task 2: Test Programs - 测试程序**
**Status: ✅ Completed - 已完成**

**Requirements (要求):**
- Write test programs to demonstrate complete coverage of language features
- 编写测试程序以展示语言特性的完整覆盖
- Include programs with varying running times based on input
- 包含运行时间随输入变化的程序

**Completed (已完成):**
- ✅ Created test programs in `examples/good_syntax/`:
  - `example1-factorial.while` - Factorial computation
  - `example6-collatz.while` - Collatz conjecture
  - `example13-fibonacci.while` - Fibonacci sequence
  - `example-arith_assign_and_bool_assign.while`
  - `example-assign_and_if_else.while`
  - `example-assign_and_if_else_and_while_do.while`
  - Multiple other test cases
- ✅ Created syntax error tests in `examples/bad_syntax/`:
  - 25+ test files for invalid syntax
  - Tests for invalid IDs, operators, numbers, strings
  - Tests for unclosed comments, missing terminators

**Files (文件):**
- `examples/good_syntax/*.while` - Valid programs
- `examples/bad_syntax/*.while` - Invalid programs

---

### **Task 3: Scanner and Parser - 扫描器和解析器**
**Status: ✅ Completed - 已完成**

**Requirements (要求):**
- Scan and parse source language program to yield AST
- 扫描并解析源代码程序以生成AST
- Develop a separate set of test programs with syntax errors
- 开发一组语法错误的测试程序
- Extensively test your compiler
- 广泛测试编译器

**Completed (已完成):**
- ✅ Implemented `scanner.py` - Lexical analyzer
  - Token definitions for all keywords, operators, identifiers
  - Handles comments, whitespace, line numbers
- ✅ Implemented `parser.py` - Syntax analyzer
  - Builds Abstract Syntax Tree (AST)
  - Handles all language constructs
- ✅ Test files:
  - `tests/test_scanner.py` - Scanner tests
  - `tests/test_parser.py` - Parser tests
- ✅ Fixed issues:
  - Relational operator precedence (`<=` vs `<`)
  - Negative number handling
  - Empty program handling

**Files (文件):**
- `scanner.py` - Lexical analyzer
- `parser.py` - Syntax analyzer
- `tests/test_scanner.py` - Scanner tests
- `tests/test_parser.py` - Parser tests

---

### **Task 4: Display AST - 显示AST**
**Status: ⚠️ Partial - 部分完成**

**Requirements (要求):**
- Display the AST
- 显示AST
- Generate a PDF of the AST for project report
- 为项目报告生成AST的PDF

**Current Status (当前状态):**
- ⚠️ File `dot_graphiic.py` exists but is incomplete
- ⚠️ File `tree.dot` is generated but visualization not fully implemented
- ❌ PDF generation not yet complete

**What Needs to be Done (需要完成的工作):**
1. Complete AST visualization in `dot_graphiic.py`
2. Generate PDF files of ASTs for sample programs
3. Test AST visualization with various programs

**Files (文件):**
- `dot_graphiic.py` - AST visualizer (incomplete)
- `tree.dot` - Generated DOT file

---

### **Task 5: Code Generation - 代码生成**
**Status: ✅ Completed - 已完成**

**Requirements (要求):**
- Convert the AST into RISC-V assembly code
- 将AST转换为RISC-V汇编代码
- Produce a standalone Fedora Linux RISC-V executable
- 生成独立的Fedora Linux RISC-V可执行文件
- Generate a custom main program in C
- 生成C语言的main程序
- Extensively test your compiler
- 广泛测试编译器

**Completed (已完成):**
- ✅ Implemented `codegen.py` - RISC-V code generator
  - Uses stack machine model
  - Generates assembly for all constructs
  - Handles variables, expressions, control flow
- ✅ Implemented `generator.py` - C main program generator
  - Generates C main program
  - Handles variable initialization from command line
  - Prints initial and final variable states
- ✅ Generated `.s` files for test programs:
  - `example1-factorial.s`
  - `example13-fibonacci.s`
  - `example6-collatz.s`
  - `example-single_assignment.s`
  - `example-seq_of_four_assignments.s`
  - `example-assign_and_if_else.s`
- ✅ Tested code generation on multiple programs

**Technical Details (技术细节):**
- Uses stack-based evaluation
- Variables stored in memory array
- Function prologue and epilogue (simplified ABI)
- Handles all arithmetic, boolean, and relational operations

**Files (文件):**
- `codegen.py` - RISC-V code generator
- `generator.py` - C main program generator
- `compiler.py` - Main compiler orchestrator
- `examples/good_syntax/*.s` - Generated assembly files

---

### **Task 6: Performance Testing - 性能测试**
**Status: ❌ Not Started - 未开始**

**Requirements (要求):**
- Carry out performance testing on `risc-machine-2.cs.unm.edu`
- 在risc-machine-2.cs.unm.edu上进行性能测试
- Use test programs from Task 2 and shared by others
- 使用任务2中的测试程序和其他人分享的程序

**What Needs to be Done (需要完成的工作):**
1. Login to RISC-V machine via SSH
2. Compile generated `.s` and `.c` files using GCC
3. Run executables and measure performance
4. Compare performance metrics
5. Document results

---

### **Task 7: Final Project Report - 最终项目报告**
**Status: ❌ Not Started - 未开始**

**Requirements (要求):**
- Write the final project report
- 编写最终项目报告

**What Needs to be Done (需要完成的工作):**
1. Write comprehensive project report
2. Include design decisions and explanations
3. Include AST visualizations
4. Include performance testing results
5. Document testing process
6. Submit all deliverables

---

## Missing Files and Functions - 缺失的文件和功能

### **1. Complete DOT Visualization - 完整的DOT可视化**
**File:** `dot_graphiic.py`
**Status:** Incomplete
**Priority:** High

**What to implement (需要实现):**
- Complete the AST to DOT conversion function
- 完成AST到DOT的转换功能
- Generate PDF files from DOT
- 从DOT生成PDF文件
- Test with all sample programs
- 使用所有示例程序测试

---

### **2. Test AST Visualization - 测试AST可视化**
**Task:** Generate PDF files of ASTs for key programs
**Priority:** Medium

**What to do (需要做的):**
- Generate DOT files for:
  - `example1-factorial.while`
  - `example6-collatz.while`
  - `example13-fibonacci.while`
  - `example-assign_and_if_else.while`
- Convert DOT to PDF
- Include in project report

---

### **3. Performance Testing - 性能测试**
**Task:** Run programs on RISC-V machine
**Priority:** High

**What to do (需要做的):**
1. SSH to `risc-machine-2.cs.unm.edu`
2. Test compilation of generated assembly
3. Run executables
4. Measure and document performance
5. Compare with other implementations

---

### **4. Bug Fixes - 错误修复**
**Issue:** Empty ELSE block causes `IndexError` in `codegen.py`
**Priority:** Medium

**Description (描述):**
- When an IF-THEN-ELSE has an empty ELSE block, the AST might not include the else block slot
- 当IF-THEN-ELSE有空的ELSE块时，AST可能不包含else块槽位
- This causes `IndexError: tuple index out of range` in code generation
- 这会导致代码生成中的IndexError

**Solution (解决方案):**
- Modify AST to always include ELSE block (even if empty `['skip']`)
- 修改AST以始终包含ELSE块（即使为空['skip']）
- OR modify `codegen.py` to handle missing ELSE blocks
- 或者修改codegen.py以处理缺失的ELSE块

---

## Summary - 总结

### **Completed Tasks - 已完成的任务:**
1. ✅ Task 1: Concrete syntax definition
2. ✅ Task 2: Test programs
3. ✅ Task 3: Scanner and parser
4. ✅ Task 5: Code generation (mostly complete)

### **Partially Completed - 部分完成:**
1. ⚠️ Task 4: AST visualization (needs PDF generation)

### **Not Started - 未开始:**
1. ❌ Task 6: Performance testing on RISC-V machine
2. ❌ Task 7: Final project report

### **Bugs to Fix - 需要修复的错误:**
1. ⚠️ Empty ELSE block handling in `codegen.py`

---

## Next Steps - 下一步

### **Immediate Priority - 立即优先级:**
1. Complete AST visualization and PDF generation
2. Fix the empty ELSE block bug
3. Start performance testing on RISC-V machine
4. Begin writing project report

### **Testing Required - 需要的测试:**
1. Compile and run all generated assembly files
2. Verify all test programs work correctly
3. Measure performance metrics
4. Generate AST visualizations for report

---

## Files Status - 文件状态

### **Core Implementation - 核心实现:**
- ✅ `scanner.py` - Complete and tested
- ✅ `parser.py` - Complete and tested
- ✅ `codegen.py` - Complete, needs bug fix
- ✅ `generator.py` - Complete
- ✅ `compiler.py` - Complete

### **Testing - 测试:**
- ✅ `tests/test_scanner.py` - Complete
- ✅ `tests/test_parser.py` - Complete

### **Documentation - 文档:**
- ✅ `codegen_design_guide.md` - Complete
- ✅ `codegen_presentation_guide.md` - Complete
- ✅ `scanner_parser_issues_bilingual.md` - Complete

### **Needs Work - 需要工作:**
- ⚠️ `dot_graphiic.py` - Incomplete
- ❌ PDF visualizations - Not generated
- ❌ Performance test results - Not started
- ❌ Project report - Not started

---

**Last Updated:** Generated based on current project state
**更新于:** 基于当前项目状态生成
