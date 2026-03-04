`timescale 1ns / 1ps

module machine_d_tb;
    // Your code goes here.  DO NOT change anything that is already given! Otherwise, you will not be able to pass the tests!
    reg x;
    reg CLK;
    reg RESET;
    wire F;
    wire [2:0] S;

    machine_d UUT(.x(x), .CLK(CLK), .RESET(RESET), .F(F), .S(S));

    //clock generator
    initial begin
        CLK=0;
        forever #10 CLK=~CLK;
    end

    //simulator
    initial begin
        $dumpfile("machine_d_sim.vcd");
        $dumpvars(0,machine_d_tb);

        x=1'b0;
        RESET=1'b1;
        #100;

        RESET=1'b0;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b1;
        #20

        x=1'b1;
        #20

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b1;
        #20

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b1;
        #20

        x=1'b1;
        #20

        x=1'b1;
        #20

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        x=1'b0;
        #20;

        $finish;


    end
endmodule