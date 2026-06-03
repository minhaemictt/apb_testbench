class apb_slave_transaction;
    //the transaction is responsible for 3 things, declare the stimulus, constraint, and the utility function

    //Stimulus declaration
    rand bit[31:0]  apb_prdata;
    rand bit        apb_pready;
    bit [15:0]      apb_paddr;
    bit             apb_pwrite;
    bit [31:0]      apb_pwdata;
    //Constraint declaration
    //None


    //utility function


    virtual function apb_slave_transaction copy ();
        copy = new();
        copy.apb_pready = this.apb_pready;
        copy.apb_prdata = this.apb_prdata;
        copy.apb_paddr  = this.apb_paddr;
        copy.apb_pwrite = this.apb_pwrite;
        copy.apb_pwdata = this.apb_pwdata;
        return copy;
    endfunction

endclass
