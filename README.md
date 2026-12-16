# Assignment-1-Assembly
A. Project Overview
In this assignment I created a program called Numeric Data Inspector. It shows how a computer stores numbers and performs basic calculations. I also learned how to work with memory and registers.
B. Environment and Program Structure
I used SASM with NASM and x86-64 architecture. The .data section stores variables with initial values. The .bss section reserves memory for results. The .text section contains program instructions. The global main command defines the main entry point. Registers store values inside the CPU while memory is used to keep data.
C. Data Representation
I used DB for 1 byte. DW for 2 bytes. DD for 4 bytes and DQ for 8 bytes. A variable stores a value in memory while equ defines a constant. The number 42 in binary is 0010 1010 and in hexadecimal it is 0x2A. Negative numbers use Two's Complement. For example -37 is stored as 0xFFFFFFFFFFFFFFDB. The computer uses little-endian format which means that bytes are stored in reverse order. For qword_value the order is 88 77 66 55 44 33 22 11.
D. Implementation and Results
I used MOV to move values between registers and memory. MOVZX copies smaller values into larger registers and fills the empty bits with zeros. I used ADD for addition. SUB for subtraction. IMUL for multiplication and DIV for division. Before division I set RDX to zero because it is used together with RAX.
My program produced the expected results. Addition gave 133. Subtraction gave 117. Multiplication gave 1000. Division gave 15 with a remainder of 5. The signed calculation -37 + 8 gave -29. I checked the results using the SASM debugger and inspected the register and memory values.
E. Instructions to Assemble and Run
I opened numeric_inspector.asm in SASM and selected NASM with x86-64 mode. Then I assembled the program and started debugging. I used breakpoints to check the values in registers and memory.
F. Reflection
While working on this assignment I learned how to use different data sizes and move values between memory and registers. I also practiced basic math operations and learned that division saves the answer and the remainder in two different registers. Since the program does not display results I used the debugger to check if everything worked correctly.

![Registers](docs/screenshots/registers.png)
![Copies in memory](docs/screenshots/memory_copies.png)
![Arithmetic results](docs/screenshots/memory_results.png)
