
module async_fifo_tb;

parameter DATA_WIDTH=8;
parameter ADDR_WIDTH=3;
localparam DEPTH=(1<<ADDR_WIDTH);

reg wr_clk, rd_clk, rst;
reg wr_en, rd_en;
reg [DATA_WIDTH-1:0] din;
wire full, empty;
wire [DATA_WIDTH-1:0] dout;

async_fifo #(
 .DATA_WIDTH(DATA_WIDTH),
 .ADDR_WIDTH(ADDR_WIDTH)
) dut(
 .wr_clk(wr_clk), .rd_clk(rd_clk), .rst(rst),
 .wr_en(wr_en), .rd_en(rd_en),
 .din(din),
 .full(full), .empty(empty), .dout(dout)
);

// clocks
initial wr_clk=0;
always #5 wr_clk=~wr_clk;
initial rd_clk=0;
always #7 rd_clk=~rd_clk;

// scoreboard
byte ref_q[$];
integer pass_cnt=0, fail_cnt=0, wr_cnt=0, rd_cnt=0;

// reset
task automatic reset_dut;
begin
 rst=1; wr_en=0; rd_en=0; din=0;
 repeat(5) @(posedge wr_clk);
 rst=0;
 repeat(3) @(posedge rd_clk);
 ref_q.delete();
end
endtask

task automatic write_fifo(input [7:0] d);
begin
 @(posedge wr_clk);
 if(!full) begin
   wr_en<=1; din<=d;
   ref_q.push_back(d);
   wr_cnt++;
 end
 @(posedge wr_clk);
 wr_en<=0; din<=0;
end
endtask

task automatic read_fifo;
reg [7:0] exp;
begin
 @(posedge rd_clk);
 if(empty) begin
   rd_en<=0;
   $display("[%0t] READ BLOCKED",$time);
   return;
 end
 rd_en<=1;
 @(posedge rd_clk);
 rd_en<=0;
 @(posedge rd_clk);
 exp=ref_q.pop_front();
 rd_cnt++;
 if(dout===exp) begin
   pass_cnt++;
   $display("[%0t] PASS exp=%0d got=%0d",$time,exp,dout);
 end else begin
   fail_cnt++;
   $display("[%0t] FAIL exp=%0d got=%0d",$time,exp,dout);
 end
end
endtask

task automatic basic_test;
integer i;
begin
 for(i=0;i<DEPTH;i=i+1) write_fifo(i);
 for(i=0;i<DEPTH;i=i+1) read_fifo();
end
endtask

task automatic full_test;
integer i;
begin
 for(i=0;i<DEPTH;i=i+1) write_fifo(i+20);
 write_fifo(8'hAA);
 write_fifo(8'h55);
end
endtask

task automatic empty_test;
integer i;
begin
 for(i=0;i<DEPTH;i=i+1) read_fifo();
 read_fifo();
end
endtask

task automatic wraparound_test;
integer i;
begin
 for(i=0;i<DEPTH/2;i=i+1) write_fifo(i);
 for(i=0;i<DEPTH/2;i=i+1) read_fifo();
 for(i=DEPTH;i<DEPTH+DEPTH/2;i=i+1) write_fifo(i);
 while(ref_q.size()!=0) read_fifo();
end
endtask

task automatic random_test;
integer i;
begin
 for(i=0;i<20;i=i+1) begin
   write_fifo($urandom);
   repeat(2) @(posedge rd_clk);
   read_fifo();
 end
end
endtask

initial begin
 $fsdbDumpfile("async_fifo.fsdb");
 $fsdbDumpvars(0,async_fifo_tb);
 reset_dut();
 basic_test();
 full_test();
 empty_test();
 wraparound_test();
 random_test();
 repeat(10) @(posedge wr_clk);
 $display("Writes=%0d Reads=%0d Pass=%0d Fail=%0d Queue=%0d",
           wr_cnt,rd_cnt,pass_cnt,fail_cnt,ref_q.size());
 #20 $finish;
end

endmodule

