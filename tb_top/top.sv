`include "../package/package.sv"
//importing uvm pkgs
import uvm_pkg::*;
import ram_pkg::*;

module top;
    
    bit clk, rst;

    
    // Instance of Interface
    my_int in(clk, rst);

    initial begin
       // clk =1;
        forever #5 clk = ~clk;  
    end

    initial begin
        rst = 0;
        
        #10
        rst = 1;
    end

    // Instance of DUT
    ram dut(
        .din(in.din),
        .addr(in.addr),
        .rst(in.rst),
        .clk(in.clk),
        .wr_rd(in.wr_rd),
        .dout(in.dout)
    );
    
//    bind ram my_int checks(.*); 
    //when we write assertions in separate module or seperate entity we need to bind to dut 
    //but when we wrote assertions in interface no need to bind it.
    initial begin
                run_test(" ");
            end   

            //passing interfce from top to monitor1
            initial uvm_config_db#(virtual my_int)::set(null,"*","my_interface",in);
           

endmodule

