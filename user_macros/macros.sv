//user defined macros

//macro for function new for objcects
`define OBJ\
                function new(string name = " ");\
                    super.new(name);\
                endfunction

//macro for registering objcects
`define OBJ_REG(obj)\
                `uvm_object_utils(obj)

//macro for function new for components
`define COMP\
                function new(string name = " ", uvm_component parent = null);\
                    super.new(name,parent);\
                endfunction

//macro for registering components
`define COMP_REG(comp)\
                `uvm_component_utils(comp)

//User macro for retreiving virtual interface from config db
`define VIRTUAL_INTF(vif) if(!(uvm_config_db#(virtual my_int)::get(this,"*","my_interface",vif)))\
                            `uvm_fatal(get_full_name(),"CONFIGERR - FAILED TO RETREIVE VIRTUAL INTERFACE")
