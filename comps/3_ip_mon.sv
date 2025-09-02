//input monitor
class monitor1 extends uvm_monitor;
   
    //Factory Registration
    `COMP_REG(monitor1)
    
    //Calling uvm_component with super.new passing name and parent as args
    `COMP

    ram_seq_item si;

    bit [7:0] mem [15:0];
    
    uvm_analysis_port #(ram_seq_item) ip_analysis_port;

    virtual my_int vif;
        
    //Build Phase
    function void build_phase(uvm_phase phase);
        ip_analysis_port    =   new("ip_analysis_port",this);
        `VIRTUAL_INTF(vif)
        
        //if(!(uvm_config_db#(virtual my_int)::get(this,"*","my_interface",vif)))
        //    `uvm_fatal(get_type_name(),"CONFIGERR - FAILED TO RETREIVE VIRTUAL INTERFACE")
    endfunction:build_phase
    
    //run_phase
    task run_phase(uvm_phase phase);
        si  =   ram_seq_item::type_id::create("si");
        wait(vif.rst);
        forever begin
         //  uvm_report_info("[MONITOR1]","Monitor Data start",UVM_NONE);
           @(vif.addr, vif.din, vif.wr_rd);
                si.addr  =   vif.addr;
                si.din   =   vif.din;
                si.wr_rd =   vif.wr_rd;
                bfm();
         //   uvm_report_info("[MONITOR1]","Monitor Data end",UVM_NONE);
         //       si.print();
                @(negedge vif.clk);
                ip_analysis_port.write(si);
        end
    endtask:run_phase  

//////////////////////////////////////////////////////////////////////////////////////////////////////////
    task bfm();
            //@(posedge vif.clk);
            if(si.wr_rd)
                 mem[vif.addr] <= vif.din;
            if(!si.wr_rd)
                 si.dout       <= mem[vif.addr];
    endtask
/////////////////////////////////////////////////////////////////////////////////////////////////////////


endclass:monitor1
