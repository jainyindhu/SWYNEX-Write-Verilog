`timescale 1ns/1ps

module tb_digital_controller;
    reg reset;
    reg enable;
    reg input_a;
    reg input_b;
    wire output_y;

    integer i;
    integer errors;
    reg expected;

    digital_controller dut (
        .reset(reset),
        .enable(enable),
        .input_a(input_a),
        .input_b(input_b),
        .output_y(output_y)
    );

    initial begin
        errors = 0;
        $display("Starting Digital Controller Verification");
        $display("case_id reset enable input_a input_b expected observed result");

        for (i = 0; i < 16; i = i + 1) begin
            reset   = (i >> 3) & 1;
            enable  = (i >> 2) & 1;
            input_a = (i >> 1) & 1;
            input_b = i & 1;
            expected = (~reset) & enable & input_a & input_b;

            #10;

            if (output_y !== expected) begin
                errors = errors + 1;
                $display("T%02d %b %b %b %b %b %b FAIL",
                         i+1, reset, enable, input_a, input_b,
                         expected, output_y);
            end else begin
                $display("T%02d %b %b %b %b %b %b PASS",
                         i+1, reset, enable, input_a, input_b,
                         expected, output_y);
            end
        end

        if (errors == 0)
            $display("ALL TESTS PASSED (16/16)");
        else
            $display("FAILED TESTS = %0d", errors);

        $finish;
    end
endmodule
