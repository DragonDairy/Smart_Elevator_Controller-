`timescale 1ns/1ps

module elevator_coverage(
    input logic clk,
    input logic rst,
    input logic [4:0] floor_req,
    input logic [2:0] curr_floor,
    input logic moving,
    input logic door_open,
    input logic overload,
    input logic emergency
);


    logic direction_up;
    logic direction_down;

    always_comb begin
        direction_up   = 0;
        direction_down = 0;

        if (moving && !$isunknown(curr_floor)) begin
            if (curr_floor > $past(curr_floor))
                direction_up = 1;
            else if (curr_floor < $past(curr_floor))
                direction_down = 1;
        end
    end

  

    covergroup elevator_cg @(posedge clk);

        // Floors visited
        coverpoint curr_floor {
            bins floor0 = {0};
            bins floor1 = {1};
            bins floor2 = {2};
            bins floor3 = {3};
            bins floor4 = {4};
            bins floor5 = {5};
        }

        // Requests per floor
        coverpoint floor_req {
            bins req0 = {5'b00001};
            bins req1 = {5'b00010};
            bins req2 = {5'b00100};
            bins req3 = {5'b01000};
            bins req4 = {5'b10000};
        }

        // Direction coverage
        coverpoint direction_up   { bins up   = {1}; }
        coverpoint direction_down { bins down = {1}; }

        // Door activity
        coverpoint door_open {
            bins open  = {1};
            bins close = {0};
        }

        // Emergency & overload events
        coverpoint emergency { bins trig = {1}; }
        coverpoint overload  { bins trig = {1}; }

        // Cross coverage: floor × request × direction
        cross curr_floor, floor_req, direction_up;

    endgroup

    elevator_cg cov = new();

endmodule
