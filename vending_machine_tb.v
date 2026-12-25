
`timescale 1ns/1ps

module vending_machine_tb;

    // Testbench signals
    reg clk;
    reg reset;
    reg coin5;
    reg coin10;

    wire dispense;
    wire change5;

    // Instantiate DUT (Design Under Test)
    vending_machine DUT (
        .clk(clk),
        .reset(reset),
        .coin5(coin5),
        .coin10(coin10),
        .dispense(dispense),
        .change5(change5)
    );

    // Clock generation: 10 ns period
    always #5 clk = ~clk;

    // Task to insert a coin for one clock cycle
    task insert_coin;
        input coin5_value;
        input coin10_value;
        begin
            @(negedge clk);
            coin5 = coin5_value;
            coin10 = coin10_value;

            @(negedge clk);
            coin5 = 0;
            coin10 = 0;
        end
    endtask

    // Task to check outputs
    task check_output;
        input expected_dispense;
        input expected_change;
        begin
            #1;
            if (dispense !== expected_dispense ||
                change5 !== expected_change) begin

                $display("FAIL at time %0t", $time);
                $display("Expected dispense=%b change=%b",
                         expected_dispense, expected_change);
                $display("Actual   dispense=%b change=%b",
                         dispense, change5);
                $stop;
            end
            else begin
                $display("PASS at time %0t: dispense=%b change=%b",
                         $time, dispense, change5);
            end
        end
    endtask

    // Main test sequence
    initial begin

        clk = 0;
        reset = 1;
        coin5 = 0;
        coin10 = 0;

        $display("================================");
        $display(" VENDING MACHINE TEST STARTED");
        $display("================================");

        // Apply reset
        repeat(2) @(negedge clk);
        reset = 0;

        // TEST 1: Insert Rs.10
        $display("TEST 1: Insert Rs.10");
        insert_coin(0,1);
        check_output(1,0);
        @(negedge clk);
        check_output(0,0);

        // TEST 2: Insert Rs.5 + Rs.5
        $display("TEST 2: Insert Rs.5 + Rs.5");
        insert_coin(1,0);
        insert_coin(1,0);
        check_output(1,0);
        @(negedge clk);
        check_output(0,0);

        // TEST 3: Insert Rs.5 + Rs.10
        $display("TEST 3: Insert Rs.5 + Rs.10");
        insert_coin(1,0);
        insert_coin(0,1);
        check_output(1,1);
        @(negedge clk);
        check_output(0,0);

        // TEST 4: Reset functionality
        $display("TEST 4: Reset functionality");
        insert_coin(1,0);
        @(negedge clk);
        reset = 1;
        @(negedge clk);
        check_output(0,0);
        reset = 0;

        $display("================================");
        $display(" ALL TESTS COMPLETED");
        $display("================================");

        #10;
		$stop;

    end

endmodule
