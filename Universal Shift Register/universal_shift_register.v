```verilog
//====================================================
// 4-Bit Universal Shift Register
//====================================================

module universal_shift_register (
    input        clk,
    input        reset,
    input  [1:0]  sel,
    input        serial_left,
    input        serial_right,
    input  [3:0]  parallel_in,
    output reg [3:0] q
);

    always @(posedge clk) begin

        if (reset) begin
            q <= 4'b0000;
        end

        else begin
            case (sel)

                // 00 - Hold
                2'b00: begin
                    q <= q;
                end

                // 01 - Shift Right
                2'b01: begin
                    q <= {serial_right, q[3:1]};
                end

                // 10 - Shift Left
                2'b10: begin
                    q <= {q[2:0], serial_left};
                end

                // 11 - Parallel Load
                2'b11: begin
                    q <= parallel_in;
                end

                default: begin
                    q <= q;
                end

            endcase
        end
    end

endmodule
```
