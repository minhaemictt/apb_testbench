`timescale 1ns/1ps //it is usually follows this convention where <time unit>/<time precision>
//include the interface file as it has not been include inside the package
`include "apb_interface.sv"
`include "apb_slave_package.sv"
module apb_slave_top ();
    import apb_slave_pkg::*;    

    logic                           clk;
    apb_slave_environment           env;
    int                             num_tr;

    apb_interface apb_if  (.clk(clk));
    apb_master APB (
        .clk              (clk),
        .reset_n          (apb_if.reset_n),

        .apb_psel       (apb_if.apb_psel),
        .apb_penable    (apb_if.apb_penable),
        .apb_paddr      (apb_if.apb_paddr),
        .apb_pwrite     (apb_if.apb_pwrite),
        .apb_pwdata     (apb_if.apb_pwdata),

        .apb_prdata     (apb_if.apb_prdata),
        .apb_pready     (apb_if.apb_pready)

    );
    initial begin
        clk = 1'b0;
    end
    always begin
        #5 clk = ~clk;
    end

    initial begin
        env = new(apb_if, 32);
        env.run();
        @(posedge clk);
        $finish();
    end

    initial begin
        $dumpfile("apb_slave_top.vcd");
        $dumpvars(0, apb_slave_top);
    end
endmodule