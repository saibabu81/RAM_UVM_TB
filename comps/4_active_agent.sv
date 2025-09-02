class a_agent extends uvm_agent;

    `COMP_REG(a_agent)

    `COMP
    
    ram_seqr   seqr;        //handle for sequencer
    ram_driver dri;         //handle for driver
    monitor1   mon1;        //handle for monitor 1(input monitor)
    

    //Build Phase
    function void build_phase(uvm_phase phase);
        seqr    =   ram_seqr    ::type_id::create("seqr",this);
        dri     =   ram_driver  ::type_id::create("dri",this);
        mon1    =   monitor1    ::type_id::create("mon1",this);

    endfunction:build_phase

    //Connect phase
    function void connect_phase(uvm_phase phase);

        dri.seq_item_port.connect(seqr.seq_item_export);

    endfunction:connect_phase

endclass:a_agent
