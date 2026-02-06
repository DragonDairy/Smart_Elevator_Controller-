`timescale 1ns/1ps

module elevator_assertions(
    input logic clk,
    input logic rst,
    input logic [4:0] floor_req,
    input logic overload,
    input logic emergency,
    input logic [2:0] curr_floor,
    input logic moving,
    input logic door_open
);

    
    //  Elevator must not move during overload
   
    property no_move_on_overload;
        @(posedge clk) disable iff (rst)
            overload |-> (moving == 0);
    endproperty
    assert property(no_move_on_overload)
        else $error("ASSERT FAIL: Elevator moved during overload!");


    // Elevator must stop when emergency is activated
    
    property stop_on_emergency;
        @(posedge clk) disable iff (rst)
            emergency |-> (moving == 0);
    endproperty
    assert property(stop_on_emergency)
        else $error("ASSERT FAIL: Elevator moved during emergency!");

   
    //  Door must be open when a request matches current floor
   
    property door_opens_on_arrival;
        @(posedge clk) disable iff (rst)
            (floor_req[curr_floor] == 1 && moving == 0) |-> door_open;
    endproperty
    assert property(door_opens_on_arrival)
        else $error("ASSERT FAIL: Door did NOT open on arrival!");

    
    //  Elevator moves only one floor step at a time
    
    property one_floor_at_a_time;
        @(posedge clk) disable iff (rst)
            moving |-> (curr_floor - $past(curr_floor) == 1 ||
                        curr_floor - $past(curr_floor) == -1);
    endproperty
    assert property(one_floor_at_a_time)
        else $error("ASSERT FAIL: Elevator skipped floors!");

    
    //  Illegal floor numbers should never occur
    
    property invalid_floor_range;
        @(posedge clk) disable iff (rst)
            curr_floor <= 5;
    endproperty
    assert property(invalid_floor_range)
        else $error("ASSERT FAIL: Elevator went to an invalid floor!");

endmodule
