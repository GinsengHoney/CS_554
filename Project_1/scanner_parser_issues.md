# Scanner and Parser Issues Report

## Issue 1: Line Number Inconsistency in Token Output

### Problem Description
I've discovered something odd about the scanner/tokenizer output (I think), perhaps producing odd line numbers? Perhaps I am misinterpreting. Here is an example, using the example-summation.while program and the listing of tokens (the program shows up further down):

**Generated tokens:**
```
Token(type='var', value='y', line=3, column=0)
Token(type='assign', value=':=', line=3, column=2)
Token(type='var', value='n', line=3, column=5)
Token(type='seq', value=';', line=3, column=6)
Token(type='var', value='sum', line=4, column=0)
Token(type='assign', value=':=', line=4, column=7)
Token(type='int', value=0, line=4, column=8)
Token(type='seq', value=';', line=4, column=8)
Token(type='while', value='while', line=5, column=0)
Token(type='var', value='y', line=5, column=6)
Token(type='op_r', value='>', line=5, column=8)
Token(type='int', value=0, line=5, column=10)
Token(type='do', value='do', line=5, column=12)
Token(type='var', value='sum', line=6, column=2)
Token(type='assign', value=':=', line=6, column=6)
Token(type='var', value='sum', line=6, column=9)
Token(type='op_a', value='+', line=6, column=13)
Token(type='var', value='y', line=6, column=15)
Token(type='seq', value=';', line=6, column=16)
Token(type='var', value='y', line=7, column=2)
Token(type='assign', value=':=', line=7, column=4)
Token(type='var', value='y', line=7, column=7)
Token(type='op_a', value='-', line=7, column=9)
Token(type='int', value=1, line=7, column=11)
Token(type='od', value='od', line=8, column=0)
Token(type='seq', value=';', line=8, column=2)
Token(type='var', value='y', line=9, column=0)
Token(type='assign', value=':=', line=9, column=2)
Token(type='int', value=0, line=9, column=5)
Token(type='seq', value=';', line=9, column=6)
Token(type='var', value='output', line=10, column=0)
Token(type='assign', value=':=', line=10, column=7)
Token(type='var', value='sum', line=10, column=10)
```

It makes sense that if the y := assignment is on line 3, then the output := assignment is on line 10, so that's consistent and fine. But why is line 3 being cited as the line for the y := n assignment? I only paid attention to this today because I was trying to understand a parser error for one of the new example files Darko posted yesterday and had trouble figuring out where a supposed line number actually was in the code.

### Analysis
The core issue is a **line number inconsistency**:
1. **Token display**: All tokens for `y := n` are marked as line 3
2. **Actual code**: But the user believes this assignment statement might not be on line 3
3. **Impact**: This makes it difficult to locate actual code positions when parser errors occur

### Possible Causes
1. **Scanner line number calculation error**
2. **File reading issues**
3. **Whitespace line handling problems**

---

## Issue 2: Relational Operator Tokenization Problem

### Problem Description
I am now seeing also an issue with tokenizing the relational operator `<=`, or should be caught at the level of the parser? Here's a snippet of the token output for a test file whose while() loop has a condition `i * i <= range`:

**Tokenization Issue with `<=`:**
The scanner was not properly tokenizing the `<=` operator, treating it as two separate tokens `<` and `=` instead of a single relational operator.

**Working Example with `>=`:**
Notice from that same example test file, an earlier condition had a `>=` and it tokenized just fine.

### Solution Applied
So in the main branch (without yet committing) I tried modifying the order of disjunctions for the relational operators, and that seems to have helped:

**Before:**
```python
# ("op_r",  r'=|<|<=|>=|>'),  # Bin relational ops
```

**After:**
```python
("op_r", r'=|<=|<|>=|>'), # Bin relational ops
```

So now it catches the 2-character `<=` before the single character `<`. I am actually disappointed that that seems to work because that changes my understanding of how the regex approach is working, but it makes some sense.

After a little more testing, that seems to be working in general, so I will go ahead and commit that (the reordering of the disjunction in the regex) to main. [done ✅]

### Technical Explanation
The issue was with **regex precedence**. When using alternation (`|`) in regex, the engine tries to match patterns from left to right. If `<` comes before `<=` in the pattern, it will match `<` first and consume that character, leaving only `=` for the next token.

By reordering to put `<=` before `<`, the regex engine matches the longer pattern first, correctly tokenizing the two-character operator.

---

## Issue 3: Empty IF-THEN-ELSE Blocks

### Problem Description
Here is another issue I sort of hoped wouldn't come up but thought it might: a skip command as the only command in the then block of an if-then-else statement. Right now the AST construction assumes that circumstance would not happen, but at least one of Darko's new examples posted does just that (its the primescounter.while example). This is somewhat awkward to fix and also awkward to know what to display in the visual representation of the AST.

### Continued IF-THEN-ELSE Saga
I went ahead and dealt with the possibly "empty" IF-THEN block by keeping a 'skip' in the IF-THEN block; that way it acts as a place-holder and the ELSE block then doesn't get misinterpreted as the IF-THEN block.

This then brings up an issue in the codegen.py — as the AST works right now, if the ELSE block of an IF-THEN-ELSE statement is empty, then nothing shows up in the AST for that "slot," producing something like:
```
(IF, 'bool', [stmt1, stmt2, … stmtn])
```

But it looks like the codegen is assuming somewhere that there is always an ELSE block to consider. Basically, I'm seeing an error like this:
```
else_block = stmt[3]
IndexError: tuple index out of range
```

### Possible Solutions
There are at least 2 ways we might deal with this:

1. **Modify the AST** to still include an empty ELSE (basically it would show up as a list with a 'skip', something like:
   ```
   (IF, condition, [stmt1, stmt2], ['skip'])
   ```

2. **Modify the codegen.py code** to be a little smarter to realize that there might not be an ELSE portion of an IF statement.

### Visualization Considerations
The "printing" of the AST is somewhat independent of that — even if we include SKIP statements in a sequence, we could still omit them in the visualization. I kind of don't like that combination of circumstances, because then the graphic depiction is misleading to anyone trying to understand what's needed/happening in the code.

---

## Summary

These issues highlight several challenges in compiler construction:

1. **Line number tracking accuracy** in the scanner
2. **Regex precedence** in tokenization patterns
3. **AST structure consistency** for control flow statements
4. **Code generation robustness** for edge cases

Each issue requires careful consideration of the trade-offs between simplicity, correctness, and maintainability.

