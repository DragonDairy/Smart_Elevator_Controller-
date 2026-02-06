module elevator (
    input  logic        clk,
    input  logic        rst,
    input  logic [4:0]  floor_req,   // One-hot requests for floors 0–4
    input  logic        overload,    // 1 = too many people
    input  logic        emergency,   // 1 = emergency stop
    output logic [2:0]  curr_floor,  // Current floor
    output logic        moving,      // 1 = motor active
    output logic        door_open    // 1 = door open
);

    // FSM encoding
    typedef enum logic [1:0] {
        IDLE        = 2'b00,
        MOVING_UP   = 2'b01,
        MOVING_DOWN = 2'b10,
        DOOR_OPEN   = 2'b11
    } state_t;

    state_t state, next_state;

    // Latched requests
    logic [4:0] req_latch;

    // Door timer
    logic [3:0] door_timer;

    
    // Latch incoming floor requests

    always_ff @(posedge clk or posedge rst) begin
        if (rst)
            req_latch <= 5'b0;
        else 
            req_latch <= req_latch | floor_req; // Accumulate requests
    end

    
    // Next-state logic
    
    always_comb begin
        next_state = state;

        if (emergency)
            next_state = IDLE;

        else begin
            case (state)

            
                IDLE: begin
                    if (overload)
                        next_state = IDLE;
                    else if (req_latch != 0) begin
                        if (|req_latch[curr_floor+1 : 4])
                            next_state = MOVING_UP;
                        else if (|req_latch[0 : curr_floor-1])
                            next_state = MOVING_DOWN;
                        else
                            next_state = DOOR_OPEN;
                    end
                end

                
                MOVING_UP: begin
                    if (overload)
                        next_state = IDLE;
                    else if (req_latch[curr_floor+1])
                        next_state = DOOR_OPEN;
                    else if (~|req_latch[curr_floor+1 : 4])
                        next_state = IDLE;
                end

                
                MOVING_DOWN: begin
                    if (overload)
                        next_state = IDLE;
                    else if (req_latch[curr_floor-1])
                        next_state = DOOR_OPEN;
                    else if (~|req_latch[0 : curr_floor-1])
                        next_state = IDLE;
                end

                
                DOOR_OPEN: begin
                    if (door_timer == 4)
                        next_state = IDLE;
                end

            endcase
        end
    end

    // State + Counters Update

    always_ff @(posedge clk or posedge rst) begin
        if (rst) begin
            state <= IDLE;
            curr_floor <= 0;
            door_timer <= 0;
        end

        else begin
            state <= next_state;

            if (state == MOVING_UP)
                curr_floor <= curr_floor + 1;

            else if (state == MOVING_DOWN)
                curr_floor <= curr_floor - 1;

            if (state == DOOR_OPEN)
                door_timer <= door_timer + 1;
            else
                door_timer <= 0;
        end
    end

    
    // Output logic
    assign moving    = (state == MOVING_UP || state == MOVING_DOWN);
    assign door_open = (state == DOOR_OPEN);

endmodule
