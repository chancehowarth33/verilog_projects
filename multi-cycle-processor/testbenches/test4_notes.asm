	LLB R1, 0X8A  // R1 = 0x008A good
	LLB R6, 0X80  // R6 = 0x0080 good
	LHB R6, 0X01  // R6 = 0x0180 good	
	SW R1, R6, 0  // Value in R1 -> ADDR:0x0180 good
	LLB R1, 0X10  // R1 = 0010 good
	LLB R2, 0X70  // R2 = 0070 good
	LLB R3, 0X02  // R3 = 0002 good
WR_LP1:	SW  R1, R2, // 0010 -> addr = 0070 good
	ADD R2, R2, R3  // R2 -> 0x0072 good
	SUB R1, R1, R3  // R1 -> 0x000e good
	B 000, WR_LP1 	// 000 = not equal, taken until R1 = 0 good
	LLB R1, 0X10    // R1 = 0x0010 good
	LLB R2, 0X70	// R2 = 0x0070	good
	LLB R5, 0X80	// R5 = 0x0080 good
MV_LP:	LW R4, R2, 0 // addr = 0x0070, R4 = 0010 good
	ADD R2, R2, R3 //  
	SW R4, R5, 0  // 
	ADD R5, R5, R3	// R5 = 0x0082 good
	SUB R1, R1, R3  // R1 = 0x000e good
	B 000, MV_LP    // good
	LLB R1, 0X10	// good
	LLB R5, 0X80	// good
CHK_LP:	LW R4, R5, 0	// good
	SUB R0, R4, R1 		
	B 000, FAIL 
	ADD R5, R5, R3		
	SUB R1, R1, R3		
	B 000, CHK_LP		
	LW R2, R6, 0		
	LLB R1, 0X8A		
	SUB R0, R1, R2	
	B 000, FAIL
	LLB R6, 0X80
	LHB R6, 0X00		
	LW R2, R6, 0
	LLB R1, 0X10
	SUB R0, R1, R2
	B 001, PASS
FAIL:	LLB R1, 0XFF		
	HLT		
	ADD R11, R11, R10	
	ADD R11, R11, R10	
	ADD R11, R11, R10   
PASS:	LLB R1, 0XAA		
	LHB R1, 0XAA		
	HLT
