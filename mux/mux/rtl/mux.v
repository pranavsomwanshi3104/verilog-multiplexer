module mux2to1 (
    input wire d0 ,
    input wire d1 ,
    input wire sel ,
    output reg y 
    );

    always @(d0,d1,sel) begin
    if (sel==1'b0) 
       y = d0 ;
    else 
       y = d1 ;
    end 
endmodule 

       
 