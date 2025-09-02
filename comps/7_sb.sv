
class scoreboard extends uvm_scoreboard;
    
    //Factory Registration of components
    `COMP_REG(scoreboard)

    `COMP

    ram_seq_item ref_pkt;//for monitor1 to sb
    ram_seq_item act_pkt;//for monitor2 to sb
    ////////////////////////////////////////////////////////////////////////////////////////////////////
   
    uvm_analysis_imp #(ram_seq_item,scoreboard ) sb_analysis_imp;//output monitor to scoreboard tlm port
    uvm_blocking_put_imp #(ram_seq_item,scoreboard ) sb_put_imp;//output monitor to scoreboard tlm port
    
    ////////////////////////////////////////////////////////////////////////////////////////////////////
    int t_pass;
    int t_fail;
      
    //Build Phase
    function void build_phase(uvm_phase phase);
       
        sb_put_imp      =   new("sb_put_imp",this);
        sb_analysis_imp =   new("sb_analysis_imp",this);

    endfunction:build_phase

    function void write(input ram_seq_item rs);
            ref_pkt  =   rs;
    endfunction

    task put(input ram_seq_item rs);
            act_pkt  =   rs;
    endtask

     //run_phase
    task run_phase(uvm_phase phase);
        ref_pkt  =   ram_seq_item::type_id::create("ref_pkt");
        act_pkt  =   ram_seq_item::type_id::create("act_pkt");
        forever begin
            @(ref_pkt.dout, act_pkt.dout, ref_pkt.addr, act_pkt.addr);

                if((ref_pkt.wr_rd == 1) && (act_pkt.wr_rd == 1)) begin
                        `uvm_info(get_type_name(),"RAM IN WRITE MODE",UVM_NONE)
                        if(ref_pkt.addr == act_pkt.addr) begin
                            `uvm_info(get_type_name(),"******************** TEST PASSED ********************",UVM_NONE)
                            t_pass++;
                        end
                    end

                else if((ref_pkt.wr_rd == 0) && (act_pkt.wr_rd == 0)) begin
                        `uvm_info(get_type_name(),"RAM IN READ MODE",UVM_NONE)
                        if(ref_pkt.addr == act_pkt.addr)
                            if(ref_pkt.dout == act_pkt.dout) begin
                                `uvm_info(get_type_name(),"******************** TEST PASSED ********************",UVM_NONE)
                                t_pass++;
                            end
                    end
                else begin
                        `uvm_warning(get_full_name(),"INAPPROPRIATE OPERATION")
                        `uvm_info(get_type_name(),"******************** TEST FAILED ********************",UVM_NONE)
                         t_fail++;
                         ref_pkt.print();
                         act_pkt.print();
                    end
        end
    endtask:run_phase
    
    function void  final_phase(uvm_phase phase);
            `uvm_info("SCB",$psprintf("TOTAL TEST COUNT  %0d",t_pass + t_fail),UVM_NONE)
            `uvm_info("SCB",$psprintf("TEST PASS  COUNT  %0d",t_pass),UVM_NONE)
            `uvm_info("SCB",$psprintf("TEST FAIL  COUNT  %0d",t_fail),UVM_NONE)
    endfunction

endclass:scoreboard

/*
    
*/
