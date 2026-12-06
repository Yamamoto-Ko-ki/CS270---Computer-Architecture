#Question 1
li $t0, 8       # opcode
li $t1, 9       # rs
li $t2, 8       # rt
li $t3, 5       # immediate

sll $t0, $t0, 26
sll $t1, $t1, 21
sll $t2, $t2, 16

or $t4, $t0, $t1
or $t4, $t4, $t2
or $t4, $t4, $t3



#Question 2
li $t0, 0x012A4020

# Extract rs into $t1
srl $t1, $t0, 21
andi $t1, $t1, 0x1F

# Extract rt into $t2
srl $t2, $t0, 16
andi $t2, $t2, 0x1F

# Extract rd into $t3
srl $t3, $t0, 11
andi $t3, $t3, 0x1F

# Extract funct into $t4
andi $t4, $t0, 0x3F