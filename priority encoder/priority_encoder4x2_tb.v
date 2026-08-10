`timescale 1ns/1ps

module priority_encoder4x2_tb;

reg [3:0] D;
wire [1:0] Y;
wire Valid;

// Instantiate the DUT
priority_encoder4x2 uut(
    .D(D),
    .Y(Y),
    .Valid(Valid)
);

initial begin

    // Generate waveform
    $dumpfile("priority_encoder.vcd");
    $dumpvars(0, priority_encoder4x2_tb);

    $display("--------------------------------------");
    $display("Time\tD\tY\tValid");
    $display("--------------------------------------");

    $monitor("%0t\t%b\t%b\t%b", $time, D, Y, Valid);

    D = 4'b0000; #10;
    D = 4'b0001; #10;
    D = 4'b0010; #10;
    D = 4'b0100; #10;
    D = 4'b1000; #10;
    D = 4'b0011; #10;
    D = 4'b0111; #10;
    D = 4'b1111; #10;

    $finish;

end

endmodule