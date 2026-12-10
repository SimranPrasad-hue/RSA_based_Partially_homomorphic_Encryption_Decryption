`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 24.06.2026 13:13:56
// Design Name: 
// Module Name: encrypt
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
//   Fixes applied:
//////////////////////////////////////////////////////////////////////////////////

module encrypt(
    input clk,
    input rst,
    input start,
    input  [7:0] base,
    output reg [14:0] result,
    output reg done
    );
    
wire [14:0] gcd;
wire gcd_done;
wire mod_done;
wire [14:0] eresult;
wire start_pulse;

localparam p = 13;
localparam q = 11;
localparam e = 7;
localparam phi = (p-1)*(q-1);
localparam n = p*q;

// single shared debounce/sync for the start button
reg start_sync0, start_sync1;
always @(posedge clk or posedge rst) begin
    if (rst) begin
        start_sync0 <= 0;
        start_sync1 <= 0;
    end else begin
        start_sync0 <= start;
        start_sync1 <= start_sync0;
    end
end

localparam DEBOUNCE_LIMIT = 17'd100000;
reg [16:0] debounce_cnt;
reg start_stable;

always @(posedge clk or posedge rst) begin
    if (rst) begin
        debounce_cnt <= 0;
        start_stable <= 0;
    end else begin
        if (start_sync1 != start_stable) begin
            if (debounce_cnt >= DEBOUNCE_LIMIT) begin
                start_stable <= start_sync1;
                debounce_cnt <= 0;
            end else begin
                debounce_cnt <= debounce_cnt + 1;
            end
        end else begin
            debounce_cnt <= 0;
        end
    end
end

reg start_prev;
always @(posedge clk or posedge rst) begin
    if (rst)
        start_prev <= 0;
    else
        start_prev <= start_stable;
end

assign start_pulse = start_stable & ~start_prev;

gcd gcd_inst(.clk(clk),.rst(rst),.start_pulse(start_pulse),.gcd(gcd),.done(gcd_done),.A_CONST(phi),.B_CONST(e));
mod_exp mexp_inst(.clk(clk),.rst(rst),.start_pulse(start_pulse),.base(base),.result(eresult),.done(mod_done),.EXP(e),.MOD(n));

always@(posedge clk or posedge rst)begin
    if(rst)begin
        result <= 0;
        done <= 0;
    end
    else if(mod_done)begin
        result <= eresult;
        done <= 1;
    end
    else begin
        done <= 0;
    end
end

endmodule

module gcd(
    input clk,
    input rst,
    input start_pulse,
    input [15:0]A_CONST,B_CONST,
    output reg [14:0] gcd,
    output reg done
);
    reg [15:0] a, b;
    reg running;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            a <= 0;
            b <= 0;
            gcd <= 0;
            done <= 0;
            running <= 0;
        end
        else begin
            if (start_pulse && !running) begin
                a <= A_CONST;
                b <= B_CONST;
                done <= 0;
                running <= 1;
            end
            else if (running) begin
                if (a == b) begin
                    gcd <= a[14:0];
                    done <= 1;
                    running <= 0;
                end
                else if (a > b) begin
                    a <= a - b;
                end
                else begin
                    b <= b - a;
                end
            end
        end
    end
endmodule


module mod_exp(
    input clk,
    input rst,
    input start_pulse,
    input  [7:0] base,
    input [15:0] EXP,MOD,
    output reg [14:0] result,
    output reg done
);
    localparam IDLE        = 4'd0,
               INIT         = 4'd1,
               REDUCE_INIT  = 4'd2,   
               CAPTURE_INIT = 4'd3,   
               CHK_BIT      = 4'd4,
               SQ_START     = 4'd5,
               REDUCE       = 4'd6,
               CAPTURE      = 4'd7,
               NEXT_BIT     = 4'd8,
               FINISH       = 4'd9,
               DONE_HOLD    = 4'd10;  

    reg [3:0]  state;
    reg [15:0] exp_reg;
    reg [15:0] res_reg;    
    reg [15:0] base_pow;   
    reg [31:0] acc;        
    reg [5:0]  k;          
    reg        mul_target; 
                           
    wire [47:0] shifted_mod = {32'd0, MOD} << k;

    always @(posedge clk or posedge rst) begin
        if (rst) begin
            state  <= IDLE;
            done   <= 1'b0;
            result <= 15'd0;
        end
        else begin
            case (state)

                IDLE: begin
                    done <= 1'b0;
                    if (start_pulse) state <= INIT;
                end

                INIT: begin
                    exp_reg <= EXP;
                    res_reg <= 16'd1;
                    acc     <= {24'd0, base};
                    k       <= 6'd31;
                    state   <= REDUCE_INIT;
                end
                REDUCE_INIT: begin
                    if ({16'd0, acc} >= shifted_mod)
                        acc <= acc - shifted_mod[31:0];

                    if (k == 0)
                        state <= CAPTURE_INIT;
                    else
                        k <= k - 1;
                end

                CAPTURE_INIT: begin
                    base_pow <= acc[15:0];
                    state    <= CHK_BIT;
                end

                CHK_BIT: begin
                    if (exp_reg == 0) begin
                        state <= FINISH;
                    end
                    else if (exp_reg[0]) begin
                        acc        <= res_reg * base_pow;
                        k          <= 6'd31;
                        mul_target <= 1'b1;
                        state      <= REDUCE;
                    end
                    else begin
                        acc        <= base_pow * base_pow;
                        k          <= 6'd31;
                        mul_target <= 1'b0;
                        state      <= REDUCE;
                    end
                end

                SQ_START: begin
                    acc        <= base_pow * base_pow;
                    k          <= 6'd31;
                    mul_target <= 1'b0;
                    state      <= REDUCE;
                end
                REDUCE: begin
                    if ({16'd0, acc} >= shifted_mod)
                        acc <= acc - shifted_mod[31:0];

                    if (k == 0)
                        state <= CAPTURE;
                    else
                        k <= k - 1;
                end

                CAPTURE: begin
                    if (mul_target) begin
                        res_reg <= acc[15:0];
                        state   <= SQ_START;   
                    end
                    else begin
                        base_pow <= acc[15:0];
                        state    <= NEXT_BIT;
                    end
                end

                NEXT_BIT: begin
                    exp_reg <= exp_reg >> 1;
                    state   <= CHK_BIT;
                end

                FINISH: begin
                    result <= res_reg[14:0];
                    done   <= 1'b1;
                    state  <= DONE_HOLD;
                end
                DONE_HOLD: begin
                    if (start_pulse) begin
                        state <= INIT;
                        done  <= 1'b0;
                    end
                    else begin
                        done <= 1'b1;
                    end
                end

                default: state <= IDLE;
            endcase
        end
    end

endmodule
