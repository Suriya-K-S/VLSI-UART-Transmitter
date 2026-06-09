module uart_tx_tb;

reg clk;
reg rst;
reg start;
reg [7:0] data_in;

wire tx;
wire done;

uart_tx uut(
    .clk(clk),
    .rst(rst),
    .start(start),
    .data_in(data_in),
    .tx(tx),
    .done(done)
);

// Clock Generation
always #5 clk = ~clk;

initial begin

    clk = 0;
    rst = 1;
    start = 0;
    data_in = 8'b01000001; // ASCII 'A'

    #10;
    rst = 0;

    #10;
    start = 1;

    #10;
    start = 0;

    #200;

    $finish;

end

initial begin
    $monitor("Time=%0t TX=%b DONE=%b", $time, tx, done);
end

endmodule