class apb_slave_environment;
    mailbox #(apb_slave_transaction)                        gen2drv;
    mailbox #(apb_slave_transaction)                        mon2sb;
    apb_slave_agent                                         agent;
    apb_slave_scoreboard                                    scoreboard;

  	function new (virtual apb_interface vif, int num_tr);
        gen2drv    = new(1);
        mon2sb     = new(1);
        agent      = new(gen2drv, mon2sb, vif, num_tr);
        scoreboard = new(mon2sb);
    endfunction

    virtual task run();
        fork
            agent.run();
            scoreboard.run();
        join_none;
    endtask
    




endclass