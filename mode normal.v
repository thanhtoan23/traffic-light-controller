module mode_normal(
    //input select,
    input clk,
    input reset,
    output reg Xa, Va, Da, Xb, Vb, Db    //output reg [7:0] led_outA, led_outB
);

    reg [7:0] counter;
    reg [1:0] state;

    // State definitions
    localparam A_GREEN = 2'b00;
    localparam A_YELLOW = 2'b01;
    localparam B_GREEN = 2'b10;
    localparam B_YELLOW = 2'b11;
    localparam TIME_GREEN = 8'd15;
    localparam TIME_YELLOW = 8'd3;

    // Initial block for reset values
    initial begin
        Xa = 1'b0;
        Va = 1'b0;
        Da = 1'b0;
        Xb = 1'b0;
        Vb = 1'b0;
        Db = 1'b0;
        //led_outA = 8'd0;
        //led_outB = 8'd0;
        counter = 8'd0;
        state = A_GREEN;
    end

    always @(posedge clk or posedge reset) begin
        if (reset) begin
            Xa <= 1'b0;
            Va <= 1'b0;
            Da <= 1'b0;
            Xb <= 1'b0;
            Vb <= 1'b0;
            Db <= 1'b0;
            //led_outA <= 8'd0;
            //led_outB <= 8'd0;
            counter <= 8'd0;
            state <= A_GREEN;
        end else begin
            // Update counter
            counter <= counter + 1;

            case (state)
                A_GREEN: begin
                    if (counter < TIME_GREEN) begin
                        Xa <= 1'b1;
                        Va <= 1'b0;
                        Da <= 1'b0;
                        Xb <= 1'b0;
                        Vb <= 1'b0;
                        Db <= 1'b1;
                        //led_outA <= TIME_GREEN - counter;
                    end else begin
                        state <= A_YELLOW;
                        counter <= 8'd0;
                    end
                end
                A_YELLOW: begin
                    if (counter < TIME_YELLOW) begin
                        Xa <= 1'b0;
                        Va <= 1'b1;
                        Da <= 1'b0;
                        Xb <= 1'b0;
                        Vb <= 1'b0;
                        Db <= 1'b1;
                        //led_outA <= TIME_YELLOW - counter;
                    end else begin
                        state <= B_GREEN;
                        counter <= 8'd0;
                    end
                end
                B_GREEN: begin
                    if (counter < TIME_GREEN) begin
                        Xa <= 1'b0;
                        Va <= 1'b0;
                        Da <= 1'b1;
                        Xb <= 1'b1;
                        Vb <= 1'b0;
                        Db <= 1'b0;
                        //led_outB <= TIME_GREEN - counter;
                    end else begin
                        state <= B_YELLOW;
                        counter <= 8'd0;
                    end
                end
                B_YELLOW: begin
                    if (counter < TIME_YELLOW) begin
                        Xa <= 1'b0;
                        Va <= 1'b0;
                        Da <= 1'b1;
                        Xb <= 1'b0;
                        Vb <= 1'b1;
                        Db <= 1'b0;
                        //led_outB <= TIME_YELLOW - counter;
                    end else begin
                        state <= A_GREEN;
                        counter <= 8'd0;
                    end
                end
            endcase
        end
    end

endmodule
