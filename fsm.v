module fsm(
    input wire rst,
    input wire clk,
    input wire in,
    output wire out
);

localparam s0 = 2'd0;
localparam s1 = 2'd1;
localparam s2 = 2'd2;
localparam s3 = 2'd3;

reg [1:0] state;
reg [1:0] next_state;

always @(posedge clk or posedge rst)
begin
    if (rst)
        state <= s0;
    else
        state <= next_state;
end

always @(*)
begin
    next_state = state;

    case (state)
        s0: begin
            if (in)
                next_state = s1;
            else
                next_state = s0;
        end

        s1: begin
            if (!in)
                next_state = s2;
            else
                next_state = s1;
        end

        s2: begin
            if (in)
                next_state = s3;
            else
                next_state = s0;
        end

        s3: begin
            next_state = s0;
        end

        default: begin
            next_state = s0;
        end
    endcase
end

assign out = (state == s3);

endmodule