module machine_d(
    input wire x,
    input wire CLK,
    input wire RESET,
    output wire F,
    output wire [2:0] S
);
    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    wire A;
    wire B;
    wire C; 
    assign S={A,B,C};

    //next state bits
    wire next_A;
    wire next_B;
    wire next_C;

    //inverted signals
    wire x_i;
    wire A_i;
    wire B_i;
    wire C_i;
    not n1(x_i,x);
    not n2(A_i,A);
    not n3(B_i,B);
    not n4(C_i,C);

    //next_A minterms
    wire t1_nextA;
    wire t2_nextA;
    wire t3_nextA;
    and a1(t1_nextA,A,B_i,C_i);
    and a2(t2_nextA,B_i,C,x);
    and a3(t3_nextA,A_i,B,C,x_i);
    or o1(next_A,t1_nextA,t2_nextA,t3_nextA);

    //next_B minterms
    wire t1_nextB;
    wire t2_nextB;
    wire t3_nextB;
    and a4(t1_nextB,A_i,B,C);
    and a5(t2_nextB,A_i,C_i,x);
    and a6(t3_nextB,A,B_i,C_i,x_i);
    or o2(next_B,t1_nextB,t2_nextB,t3_nextB);

    //next_C minterms 
    wire t1_nextC;
    wire t2_nextC;
    and a7(t1_nextC,A_i,C_i);
    and a8(t2_nextC,B_i,C_i,x);
    or o3(next_C,t1_nextC,t2_nextC);
    

    //D flipflop for state bits
    dff dffA(.D(next_A), .CLK(CLK), .RESET(RESET), .Q(A));
    dff dffB(.D(next_B), .CLK(CLK), .RESET(RESET), .Q(B));
    dff dffC(.D(next_C), .CLK(CLK), .RESET(RESET), .Q(C));

    //output
    and out(F,A,B,C_i);

endmodule