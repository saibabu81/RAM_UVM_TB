class wr_rd_seq extends base_sequence;
    
    ram_seq_item si[2];    //si is the handle for seq_item
    
    //user defined macros for registering object and for function new
    `OBJ_REG(wr_rd_seq)
    
    `OBJ 
    task pre_body();
        
        foreach(si[i]) 
            si[i]   =   ram_seq_item::type_id::create($sformatf("si[%0d]",i));
    endtask

    task body();

        repeat(10) begin
            
            `uvm_do_with(si[0],{si[0].wr_rd == 1'b1;})

            #10;

            `uvm_do_with(si[1],{si[1].wr_rd == 1'b0; si[1].din == 0; si[1].addr == si[0].addr;})
            
            #10;

        end
    
    endtask

endclass
