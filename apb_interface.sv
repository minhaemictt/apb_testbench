interface apb_interface (input logic clk);
//By making it an input port, we mean that this interface doesn't generate the clock, but it receives the clock from the outside world and uses it to synchronize everything else
    logic           reset_n;

    logic           apb_pready; 
    logic[31:0]     apb_prdata;

    logic           apb_psel;
    logic           apb_penable;
    logic[15:0]     apb_paddr;
    logic           apb_pwrite;
    logic [31:0]    apb_pwdata;

    clocking cb @ (posedge clk);
    //the data type inside the clocking is meant to describe the direction of the clocking block, which must have the same direction as the testbench. In this case, it is the contradict with the APB Master
    //Also, because it only indicates the direction, we don't need to write the bus width
        output           reset_n;

        output           apb_pready; 
        output           apb_prdata;

        input           apb_psel;
        input           apb_penable;
        input           apb_paddr;
        input           apb_pwrite;
        input           apb_pwdata;

    endclocking
    clocking cb_mon @ (posedge clk);
        input           apb_pready; 
        input           apb_prdata;

        input           apb_psel;
        input           apb_penable;
        input           apb_paddr;
        input           apb_pwrite;
        input           apb_pwdata;
    endclocking
endinterface