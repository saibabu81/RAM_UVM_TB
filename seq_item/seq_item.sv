class ram_seq_item extends uvm_sequence_item;

    randc bit [7:0]din;
    randc bit [3:0]addr;
    rand  bit wr_rd;
          bit[7:0] dout;

         int q[$];
    
    `uvm_object_utils_begin(ram_seq_item)
            `uvm_field_int(din,UVM_ALL_ON|UVM_DEC)
            `uvm_field_int(addr,UVM_ALL_ON|UVM_DEC)
            `uvm_field_int(wr_rd,UVM_ALL_ON|UVM_DEC)
            `uvm_field_int(dout,UVM_ALL_ON|UVM_DEC)
    `uvm_object_utils_end

    `OBJ

    // constraint c1{ soft wr_rd dist {0:=4,1:=6};}

    constraint size {!(addr inside {q});}

    function void pre_randomize();
       if(q.size==15)
            q.delete();
    endfunction

    function void post_randomize();
       q.push_back(addr);
    endfunction

endclass:ram_seq_item
