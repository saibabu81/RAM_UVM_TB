module ram
          (
           input [7:0] din,
           input [3:0] addr,
           input rst,
           input clk,
           input wr_rd,
           output reg [7:0] dout
           );

    reg [15:0] mem [15:0];
    integer i;

    always @(posedge clk or negedge rst ) begin
            if(rst==0) begin
                dout<=0;                
                for(i=0;i<=15;i=i+1)
                    mem[i]=0;
             end
            
            else
                begin
                    if(wr_rd)
                        mem[addr]   <=  din;
                    else begin
                        dout        <= mem[addr];
                    end
                end
    end
endmodule
