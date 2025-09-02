interface my_int(input clk,rst);
        
           logic [7:0] din;
           logic [3:0] addr;
           logic wr_rd;
           logic [7:0] dout;

            
            //assertions 
            property reset_check;
                    @(posedge clk) 
                        !rst     |-> ##[0:10] rst;
            endproperty

            property data_validity_check;
                    @(posedge clk) disable iff(!rst)
                        $rose(rst)  |-> 
                        !$isunknown(dout);
            endproperty

            property write_check;
                    @(posedge clk) disable iff(!rst)
                        $rose(wr_rd) |-> (!$isunknown(addr) && !$isunknown(din));
            endproperty

            property read_addr_check;
                    @(posedge clk) disable iff(!rst)
                        !(wr_rd) |-> (!$isunknown(addr));

            endproperty
            
            property read_data_check;
                    @(posedge clk) disable iff(!rst)
                        !(wr_rd) |-> (!$isunknown(dout));
            endproperty

 //////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
            
            reset_check_assert          :     assert property(reset_check);
            data_validity_check_assert  :     assert property(data_validity_check);
            write_check_assert          :     assert property(write_check);
            read_addr_check_assert      :     assert property(read_addr_check);
            read_data_check_assert      :     assert property(read_data_check);
//////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////

endinterface
