module uart_tx(
    input clk,
    input rst,
    input start,
    input [7:0] data_in,
    output reg tx,
    output reg done
);

reg [3:0] bit_index;
reg [9:0] shift_reg;

always @(posedge clk or posedge rst)
begin

    if(rst)
    begin
        tx <= 1;
        done <= 0;
        bit_index <= 0;
    end

    else if(start)
    begin

        shift_reg <= {1'b1, data_in, 1'b0};

        bit_index <= 0;
        done <= 0;

    end

    else if(bit_index < 10)
    begin

        tx <= shift_reg[bit_index];

        bit_index <= bit_index + 1;

        if(bit_index == 9)
            done <= 1;

    end

end

endmodule