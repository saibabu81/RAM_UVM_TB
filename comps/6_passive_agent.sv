class p_agent extends uvm_agent;
  
    //Factory Registration of components
    `COMP_REG(p_agent)

    `COMP
    
    monitor2 mon2;

    //Build Phase
    function void build_phase(uvm_phase phase);

        mon2  =   monitor2::type_id::create("mon2",this);
   
    endfunction
endclass:p_agent
