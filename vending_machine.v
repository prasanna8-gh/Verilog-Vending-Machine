module vending_machine (
    input wire clk,
    input wire reset,
    input wire coin5,
    input wire coin10,
    output reg dispense,
    output reg change5
);

    // Define FSM states
    parameter IDLE = 2'b00,
              HAVE_5 = 2'b01,
              DISPENSE = 2'b10,
              DISPENSE_CHANGE = 2'b11;

    reg [1:0] present_state;
    reg [1:0] next_state;

    // State register
    always @(posedge clk or posedge reset) begin
        if (reset)
            present_state <= IDLE;
        else
            present_state <= next_state;
    end

    // Next state logic
    always @(*) begin
        next_state = present_state;

        case (present_state)

            IDLE: begin
                if (coin5 && !coin10)
                    next_state = HAVE_5;
                else if (coin10 && !coin5)
                    next_state = DISPENSE;
            end

            HAVE_5: begin
                if (coin5 && !coin10)
                    next_state = DISPENSE;
                else if (coin10 && !coin5)
                    next_state = DISPENSE_CHANGE;
            end

            DISPENSE:
                next_state = IDLE;

            DISPENSE_CHANGE:
                next_state = IDLE;

            default:
                next_state = IDLE;

        endcase
    end

    // Output logic
    always @(*) begin
        dispense = 1'b0;
        change5 = 1'b0;

        case (present_state)

            DISPENSE: begin
                dispense = 1'b1;
            end

            DISPENSE_CHANGE: begin
                dispense = 1'b1;
                change5 = 1'b1;
            end

        endcase
    end

endmodule
