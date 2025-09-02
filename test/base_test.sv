//test consists of instances of uvm_objects and uvm_components
class base_test extends uvm_test;
    
    environement    env;
    base_sequence   seq;

    //Factory Registration of components
    `COMP_REG(base_test)
    
    `COMP   
    
    //Build Phase
    function void build_phase(uvm_phase phase);
        factory.set_type_override_by_type(base_sequence::get_type(),write_seq::get_type());
        env =   environement::type_id::create("env",this);
    endfunction:build_phase 

    //end of elaboration phase
    function void end_of_elaboration_phase(uvm_phase phase);
        uvm_top.print_config();
        uvm_top.print_topology();
        factory.print();
        //uvm_factory::get().print();
    endfunction:end_of_elaboration_phase

    //run_phase
    task run_phase(uvm_phase phase);
        seq = base_sequence::type_id::create("seq");

        phase.raise_objection(this);

                seq.start(env.aa.seqr);
                #100;
        
        phase.drop_objection(this);

    endtask:run_phase  
endclass:base_test
