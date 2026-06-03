class apb_slave_monitor;
    mailbox #(apb_slave_transaction)            mon2sb;
    virtual apb_interface                       vif;
    

    function new (mailbox #(apb_slave_transaction) mon2sb, virtual apb_interface vif);
        this.mon2sb = mon2sb;
        this.vif = vif;
    endfunction

    virtual task run ();
        forever begin
            @vif.cb_mon
            if (vif.cb_mon.apb_penable & vif.cb_mon.apb_psel & vif.cb_mon.apb_pready) begin
                //we only new an object when needed
                apb_slave_transaction tr = new();
                tr.apb_paddr = vif.cb_mon.apb_paddr;
                tr.apb_pwrite = vif.cb_mon.apb_pwrite;
                tr.apb_pwdata = vif.cb_mon.apb_pwdata;
                mon2sb.put(tr);
            end
        end
    endtask
endclass