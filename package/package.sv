`include "../rtl/ram_dut.v"
`include "../interface/ram_inter.sv"
`include "../user_macros/macros.sv"

package ram_pkg;
        
        //including base classess
        `include "uvm_macros.svh"
        //importing library packages
        import uvm_pkg::*;
        

        //including tb files

        `include "../seq_item/seq_item.sv"
        `include "../seq/includes.svh"
        `include "../comps/includes.svh"
        `include "../test/includes.svh"


endpackage
