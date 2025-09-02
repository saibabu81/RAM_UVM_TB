

class subscriber extends uvm_subscriber #(ram_seq_item);

    `COMP_REG(subscriber)

    uvm_analysis_imp #(ram_seq_item,subscriber) sub_analysis_imp;
    
    ram_seq_item si;

    covergroup cg;
    
        option.per_instance = 1;

            c1   :   coverpoint si.din
                                        {
                                            option.comment  =   "WRITE DATA";
                                                
                                                wildcard bins b1 [5] = {8'b???????0};      //even
                                                wildcard bins b2 [5] = {8'b???????1};      //odd
                                                         bins b3 [1]  = {[101:201]};
                                        }
            c2  :   coverpoint  si.addr 
                                        {
                                            option.comment  =   "ADDRESS INFO";
                                                
                                                        option.auto_bin_max = 4;
                                        }

            c3  :   coverpoint si.wr_rd 
                                        {
                                            bins write = {1'b1};
                                            bins read  = {1'b0};
                                            }

    endgroup
    
   
    function new(string name = "subscriber", uvm_component parent);
            
            super.new(name,parent);
            
            sub_analysis_imp    =   new("sub_analysis_imp",this);
            cg                  =   new();
            
    endfunction
    
    function void write(ram_seq_item t);

        si  =   t;
        cg.sample();

    endfunction
endclass 
