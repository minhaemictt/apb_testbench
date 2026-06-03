class apb_slave_generator;
  mailbox #(apb_slave_transaction)  gen2drv;
  apb_slave_transaction             blueprint;
  int                               num_tr;

  function new (mailbox #(apb_slave_transaction) gen2drv, int num_tr);
    $display("[INFO] @ %0t: Creating the apb_slave_generator", $time);
    this.gen2drv = gen2drv;
    this.num_tr = num_tr;
    blueprint = new();
  endfunction

//why use task when we don't have any time delay here, it is because .put() is a time blocking code
  virtual task run ();

    repeat (num_tr) begin
      void'(blueprint.randomize);
      gen2drv.put(blueprint.copy());
      $display("GEN");
    end

  endtask

endclass


//Because of the randomize function that randomize the value, but keeps the same address
//And by using "=" will cause shallow copy, because the "put" function will take the whole "house" instead of just the value, so we also need a function that change the address

//this gonna create a blue print pattern, where we can set the desired constraint in the top module while the generator gonna fit to it no matter what

//the reason we put the transaction at the top is it is a class property, and since we would likely want to change it inside our top module/environment, we should put it at a place where we could access them
