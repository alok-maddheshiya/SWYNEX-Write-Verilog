`timescale 1ns/1ps

module digital_controller (
    input  wire clk,
    input  wire reset,     // Active-high synchronous reset (overrides enable)
    input  wire enable,    // Active-high gating enable
    input  wire input_a,
    input  wire input_b,
    output reg  output_y
);
    always @(posedge clk) begin
        if (reset) begin
            output_y <= 1'b0;
        end else if (enable) begin
            output_y <= input_a & input_b;
        end else begin
            output_y <= 1'b0;
        end
    end
endmodule