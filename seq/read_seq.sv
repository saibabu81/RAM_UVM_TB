class read_seq extends base_sequence;
    
    ram_seq_item si;    //si is the handle for seq_item
    
    `OBJ_REG(read_seq)
    
    task body();
        si  =   ram_seq_item::type_id::create("si");
        repeat(16) begin
            

            wait_for_grant();
         
            if(!si.randomize()with {wr_rd==0; din == 0; })
                `uvm_error("[sequence]","RANDOMIZATION FAILURE")
            
            send_request(si);

            wait_for_item_done();

            #10;
        end
    endtask
endclass
