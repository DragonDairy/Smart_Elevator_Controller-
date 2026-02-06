`timescale 1ns/1ps

module elevator_tb;

    logic clk, rst;
    logic [4:0] floor_req;
    logic overload, emergency;

    logic [2:0] curr_floor;
    logic moving;
    logic door_open;

    // DUT instance
    elevator dut (
        .clk(clk),
        .rst(rst),
        .floor_req(floor_req),
        .overload(overload),
        .emergency(emergency),
        .curr_floor(curr_floor),
        .moving(moving),
        .door_open(door_open)
    );


    // Clock generation
    
    always #5 clk = ~clk;

    
    // Waveform dump
    
    initial begin
        $dumpfile("elevator.vcd");
        $dumpvars(0, elevator_tb);
    end

    // Main stimulus
   
    initial begin
        clk = 0;
        rst = 1;
        floor_req = 0;
        overload = 0;
        emergency = 0;

        // Reset
        #20 rst = 0;

        // Request floor 3
        $display("\nRequesting floor 3");
        floor_req = 5'b01000;
        repeat (30) @(posedge clk);

        // Request floor 1
        $display("\nRequesting floor 1");
        floor_req = 5'b00010;
        repeat (30) @(posedge clk);

        // Overload test
        $display("\nOverload condition");
        overload = 1;
        repeat (10) @(posedge clk);
        overload = 0;

        // Emergency stop test
        $display("\nEmergency stop activated");
        emergency = 1;
        repeat (10) @(posedge clk);
        emergency = 0;

        // Final wait
        repeat (20) @(posedge clk);

        $display("\nSimulation Finished Successfully!");
        $finish;
    end

    
    // Simple monitors
    always @(posedge clk) begin
        $display("Time=%0t | Floor=%0d | Moving=%0b | Door=%0b | Req=%b",
                 $time, curr_floor, moving, door_open, floor_req);
    end

endmodule
