class apb_slave_driver;

    mailbox #(apb_slave_transaction)            gen2drv;
    //int                                         num_tr;
    virtual apb_interface                       vif;

    function new(mailbox #(apb_slave_transaction) gen2drv, virtual apb_interface vif);
        this.gen2drv = gen2drv;
        //this.num_tr  = num_tr;
        this.vif =  vif;

    endfunction
    //how can the machine knows which interface we are using if it does not be inside any package
    //by doing this.vif = vif, in the topmodule, we gonna be assign the ideal interface into the right class

    //we use task here because we have to use time delay here
    virtual task reset_seq ();
        vif.cb.reset_n <= 1'b0;
        repeat (3) @ vif.cb;
        vif.cb.reset_n <= 1'b1;
        @ vif.cb;
    endtask

//the vif.cb.apb_.. is the actual pin for the DUT, where the apb_slave_transaction tr is just the stimulus inside the mailbox
    virtual task run ();
        forever begin
            apb_slave_transaction tr;
            gen2drv.get(tr);
            vif.cb.apb_prdata <= tr.apb_prdata;
            vif.cb.apb_pready <= tr.apb_pready;
            @ vif.cb;
        end
    endtask
endclass

//unlike the generator, the tr (transaction) we are using here is just the intermediate value, which does we won't intend to change it. Thus, it is not neccessary and not practical to use it as a class property, which the function/task property here is better