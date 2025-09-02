//sequence is a parameterized class with sequence item class

class base_sequence extends uvm_sequence #(ram_seq_item);
     
    //Factory Registration
    `OBJ_REG(base_sequence)

    `OBJ
endclass

