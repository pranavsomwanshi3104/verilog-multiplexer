module tb_mux2to1 ;
    reg d0;
    reg d1;
    reg sel ;   
    wire y;

    mux2to1 DUT (
    .d0(d0), .d1(d1), .sel(sel), .y(y)
    );

    initial begin
         $dumpfile("mux.vcd");
         $dumpvars(0, tb_mux2to1);
         d0 = 0; d1 =0; sel = 0 ;
    
         #10 d0 = 1 ; d1 = 0 ; sel = 0 ;
         #10 d0 = 0; d1 = 1; sel = 0 ;
         #10 d0 =1 ; d1 =0 ; sel= 1 ;
         #10 d0 =0 ; d1= 1; sel= 1;

          #20 $finish;


          end
endmodule 

