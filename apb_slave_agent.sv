class apb_slave_agent;
    mailbox #(apb_slave_transaction)                gen2drv;
    apb_slave_generator                             gen;
    apb_slave_driver                                drv;
    apb_slave_monitor                               mon;
    int                                             num_tr;
    virtual apb_interface                           vif;
    mailbox #(apb_slave_transaction)                mon2sb;

    //class doesn't need external data to be objected, so we don't have to put it inside the parameter
    function new (mailbox #(apb_slave_transaction) gen2drv, mailbox #(apb_slave_transaction) mon2sb, virtual apb_interface vif, int num_tr);
        this.gen2drv = gen2drv;
        //the next two are classes so we must use new to create an object rather than leaving them as handle
        this.gen = new(gen2drv, num_tr);
        this.drv = new(gen2drv, vif);
        this.mon = new(mon2sb, vif);
        this.num_tr = num_tr;
        this.vif = vif;
        this.mon2sb = mon2sb;
    endfunction

    virtual task run ();
        // apb_slave_transaction tr;
        drv.reset_seq();
        fork
            gen.run();
            drv.run();
            mon.run();
        join_none
        //all three of this must run concurrently, that is the reason why we are using the "fork join_none"
    endtask
endclass