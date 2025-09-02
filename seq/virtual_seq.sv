//  wrpper class contains handles of wtite_sequence and read_seq 
//  default sequencer handle ---> m_sequencer
//  

class virtual_seq extends uvm_sequence;
    
    `OBJ_REG(virtual_seq)
    `OBJ
    write_seq wr_seq;
    read_seq  rd_seq;
    task body();
        wr_seq  =   write_seq::type_id::create("wr_seq");
        rd_seq  =   read_seq ::type_id::create("rd_seq");
            //fork
                wr_seq.start(m_sequencer);
                rd_seq.start(m_sequencer);
            //join

    endtask


endclass:virtual_seq
