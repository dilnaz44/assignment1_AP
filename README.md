# assignment1_
## A. Project Overview
The goal was to practice storing numbers of different sizes in memory, moving them into CPU registers and doing basic arithmetic operations.

In numeric_inspector.asm, I declared byte, word, dword and qword variables, copied them through registers into .bss memory and calculated addition, subtraction, multiplication, unsigned division, and signed addition.
## B. Environment and Program Structure
development environment: SASM IDE, NASM assembler, x86-64 mode
Program sections:
section .data - stores variables with starting values and constants
section .bss - reserves empty memory for saving copied values and math results
section .text - contains the actual assembly instructions
Entry point: global main and main - mark where the program starts running
Registers are fast storage slots inside the CPU used for calculations
Memory holds program variables at specific addresses and is slower than registers
## C. Data Representation
Declared Data & Sizes
byte_value db 1 byte  
word_value dw 2 byte 
dword_value dd  4 byte 
qword_value dq 8 byte 
first_number, second_number, signed_number   dq  8 bytes each
variable takes space in " .data" memory, while a constant (MULTIPLIER equ 3) is just a name replaced by 3 when assembling and uses no RAM

## Questions
### 1question
binary
decimal
hexadecimal
### 2question
42 in binary=00101010 hex=0x2A
### 3question
byte = 8 bit 
word = 16 bit
doubleword = 32 bit 
quadword = 64 bit
### 4question
unsigned stores only 0 and positive numbers
signed stores both positive and negative numbers using the highest bit as the sign bit
### 5question
flip all bits of the positive number and add 1
### 6 question 
x86-64 uses little-endian byte ordering because it stores the least significant byte at the lowest memory address
### 7question
registers are inside the CPU and very fast
memory locations are in RAM, have addresses, and are slower to access
### 8question
MOVZX - copies a smaller value into the lower bits and fills all upper bits with 0
### 9question
MOV copies data of the same size
MOVZX copies a smaller unsigned value into a larger register and pads the rest with zeros
### 10question
RIP points to the next instruction to run; general-purpose registers hold numbers and intermediate math results

## D. Implementation and Results
MOVZX to load "byte_value" and "word_value" into 64-bit registers with zero extension
MOV to load the remaining values and store results in ".bss"
For "125" and "8", I used "ADD", "SUB", "IMUL" and "DIV"
plus "ADD" for "-37 + 8" as a signed operation.

I checked the program in the SASM debugger using the registers and memory views and all transferred values and arithmetic results matched the expected values

ADD (125 + 8) = 133  
SUB (125 - 8) = 117  
IMUL (125 * 8) = 1000 
DIV (125 / 8) Quotient: 15, Remainder: 5
Signed ADD (-37 + 8) = 29

![Registers](registers.png)
![Memory] (memory.png)
## E. Instructions to Assemble and Run
1. Set up SASM: Open SASM and make sure the assembler is set to NASM and the target mode is x86-64 
2. Open the source file: Open or paste(in new editor tab) "src/numeric_inspector.asm"
3. Build and start debugging: Click Build to assemble the program without syntax errors, then click Debug to launch it under the debugger
4. Inspect registers and memory: Set a breakpoint before "ret" through, then check the **Registers** pane, next step add your ".bss" variables to the **Memory** pane to verify the values.
## F. Reflection
Working on this assignment in SASM helped me understand how different data sizes (db,dw,dd,dq), CPU registers, and memory actually work during program execution. The hardest part was keeping track of register sizes, using movzx properly, and remembering to clear rdx before div, as well as checking variables in the SASM memory window
