class ram_driver extends uvm_driver #(ram_seq_item);
    
    //Factory Registration of ram_driver as a component
    `COMP_REG(ram_driver)
    
    `COMP

    ram_seq_item si;

    virtual my_int vif;

    //Connect phase
    function void connect_phase(uvm_phase phase);
        // Getting the virtual interface from top to driver through config_db
        //user macro for retrieving 
        `VIRTUAL_INTF(vif)
    
    //    if(!(uvm_config_db#(virtual my_int)::get(this,"*","my_interface",vif)))
    //        `uvm_fatal(get_type_name(),"CONFIGERR - FAILED TO RETREIVE VIRTUAL INTERFACE")
    endfunction:connect_phase

    //run_phase
    task run_phase(uvm_phase phase);
        si  =   ram_seq_item::type_id::create("si");//Referencing  the object
        reset();
        wait(vif.rst);
                forever begin
                   seq_item_port.get_next_item(si);
                    drive(); 
                    seq_item_port.item_done();
                    seq_item_port.put(si);
                    //uvm_report_info("[DRIVER]","Driver Data",UVM_NONE);
                    //si.print();
                    @(posedge vif.clk);
                end
    endtask:run_phase  
    
/////////////////////////////////////////////////////////////////////////////////////////////////////////

    task drive();
                    //packet >>>>>>pin
                    if(si.wr_rd)
                        begin
                            vif.wr_rd    = si.wr_rd;
                            vif.addr     = si.addr;
                            vif.din      = si.din;
                        end

                    if(!si.wr_rd)
                        begin
                            vif.wr_rd    = si.wr_rd;
                            vif.addr     = si.addr;
                        end
    endtask
/////////////////////////////////////////////////////////////////////////////////////////////////////////

/////////////////////////////////////////////////////////////////////////////////////////////////////////

    task reset();
        vif.wr_rd   =   0;
        vif.addr    =   0;
        vif.din     =   0;
    endtask

/////////////////////////////////////////////////////////////////////////////////////////////////////////

endclass
