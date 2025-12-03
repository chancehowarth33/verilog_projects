	LLB R1, 0X8A	  // 0	0
	LLB R6, 0X80	  // 2  
	LHB R6, 0X01	  // 4
	SW R1, R6, 0	  // 6
	LLB R1, 0X10	  // 8
	LLB R2, 0X70	  // 10 xA
	LLB R3, 0X02	  // 12	xC
WR_LP1:	SW  R1, R2, 0 // 14 xE   
	ADD R2, R2, R3	  // 16 x10
	SUB R1, R1, R3	  // 18 x12
	B 000, WR_LP1     // 20 x14 loop to WR_LP1
	LLB R1, 0X10	  // 22	x16
	LLB R2, 0X70	  // 24 x18
	LLB R5, 0X80	  // 26 x1A
MV_LP:	LW R4, R2, 0  // 28 x1C
	ADD R2, R2, R3	  // 30 x1E
	SW R4, R5, 0      // 32 x20
	ADD R5, R5, R3	  // 34 x22
	SUB R1, R1, R3    // 36 x24
	B 000, MV_LP      // 38 x26 loop to MV_LP
	LLB R1, 0X10	  // 40 x28
	LLB R5, 0X80	  // 42 x2A
CHK_LP:	LW R4, R5, 0  // 44 x2C
	SUB R0, R4, R1	  // 46 x2E
	B 000, FAIL	      // 48 x30    NOT TAKEN at first but taken later
	ADD R5, R5, R3	  // 50 x32
	SUB R1, R1, R3	  // 52 x34
	B 000, CHK_LP	  // 54 x36    TAKEN
	LW R2, R6, 0	  // 56	x38
	LLB R1, 0X8A	  // 58 x3A
	SUB R0, R1, R2	  // 60 x3C
	B 000, FAIL       // 62 x3E
	LLB R6, 0X80      // 64 x40
	LHB R6, 0X00	  // 66 x42
	LW R2, R6, 0      // 68 x44
	LLB R1, 0X10      // 70 x46
	SUB R0, R1, R2    // 72 x48
	B 001, PASS       // 74 x4A
FAIL:	LLB R1, 0XFF  // 76 x4C
	HLT		          // 78 x4E
	ADD R11, R11, R10  //80 x50
	ADD R11, R11, R10	// 82 x52
	ADD R11, R11, R10   // 84 x54
PASS:	LLB R1, 0XAA	// 86 x56
	LHB R1, 0XAA		// 88 x58
	HLT               // 90   x5A
