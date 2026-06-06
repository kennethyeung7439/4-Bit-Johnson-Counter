module johnson_counter #(parameter n=4)(
  input clk,
  input clear, // async, active negedge
  input preset, // sync, active low
  input[n-1:0] load_cnt, // loads on !preset
  output logic[n-1:0] count
);
  
always_ff @(posedge clk or negedge clear) begin
        if (!clear) begin
            count <= 4'b0000;                    
        end
        else if (!preset) begin
            count <= load_cnt;                    
        end
        else begin
          count[3]<=!count[0];
          count[2]<=count[3]; 
   		  count[1]<=count[2]; 
    	  count[0]<=count[1]; 
        end
    end

endmodule

