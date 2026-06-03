class apb_slave_scoreboard;
    mailbox#(apb_slave_transaction)                      mon2sb;
    apb_slave_transaction                                tr;
    bit [4:0]                                            count;


    function new (mailbox #(apb_slave_transaction) mon2sb);
        this.mon2sb = mon2sb;
        count = 0;
    endfunction

    function void compare_write_transaction ();
        bit [15:0] exp_paddr;
        bit        exp_pwrite;

        exp_paddr = 16'(count);
        exp_pwrite = 1'b1;


    if (exp_pwrite !== tr.apb_pwrite) begin
        $error("expected value is: %0b", exp_pwrite);
    end 
    else if (exp_paddr !== tr.apb_paddr) begin
        $error("expected value is: %0b", exp_paddr);
    end
    endfunction

    function void compare_read_transaction ();
        bit [15:0] exp_paddr;
        bit        exp_pwrite;

        exp_paddr = 16'(count % 16);
        exp_pwrite = 1'b0;
    
        if (exp_pwrite !== tr.apb_pwrite) begin
            $error("expected value is: %0b", exp_pwrite);
        end 
        else if (exp_paddr !== tr.apb_paddr) begin
            $error("expected value is: %0b", exp_paddr);
        end
    endfunction

  
//the get function should be put inside the forever loop as every loop, we need new transaction, and also, it acts as a delay inside the forever loop as the get function is a blocking function
    virtual task run ();
        forever begin
            mon2sb.get(tr);
            if (count <= 15) begin
                compare_write_transaction();
            end
            else begin
                compare_read_transaction();
            end
            count++;
        end
    endtask

endclass
