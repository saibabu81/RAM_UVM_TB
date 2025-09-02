class monitor2 extends uvm_monitor;
    
    //Factory Registration of components
    `COMP_REG(monitor2)

    `COMP

    virtual my_int vif;
    ram_seq_item si;
    
    uvm_blocking_put_port#(ram_seq_item) op_put_port;
    
    //Build Phase
    function void build_phase(uvm_phase phase);
        op_put_port  =   new("op_put_port",this);
        `VIRTUAL_INTF(vif)
        
       // if(!(uvm_config_db#(virtual my_int)::get(this,"*","my_interface",vif)))
       //     `uvm_fatal(get_type_name(),"CONFIGERR - FAILED TO RETREIVE VIRTUAL INTERFACE")

    endfunction:build_phase

    //run_phase
    task run_phase(uvm_phase phase);

        si  =   ram_seq_item::type_id::create("si");
        wait(vif.rst);
        forever begin
            @(vif.dout , vif.addr , vif.wr_rd);
                convert();
//                uvm_report_info("[MONITOR2]","Monitor Data",UVM_NONE);
//                si.print();
                @(negedge vif.clk);
                op_put_port.put(si);
        end

    endtask:run_phase  
    
/////////////////////////////////////////////////////////////////////////////////////////////////////////

    task convert();
            //pin to packet conversion
            si.addr   =   vif.addr;
            si.din    =   vif.din;
            si.wr_rd  =   vif.wr_rd;
            si.dout   =   vif.dout;

    endtask
/////////////////////////////////////////////////////////////////////////////////////////////////////////

endclass:monitor2
