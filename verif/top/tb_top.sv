module tb_top;
  logic clk;
  logic rst_n;

  ahb_if ahb_vif(clk, rst_n);
  apb_if apb_vif(clk, rst_n);

  // Clock Gen
  initial begin
    clk = 0;
    forever #5 clk = ~clk;
  end

  // Reset Gen
  initial begin
    rst_n = 0;
    #20 rst_n = 1;
  end
  
  // =======================================================
  // DUMMY DUT model
  // =======================================================
  typedef enum {IDLE, SETUP, ACCESS} state_t;
  state_t state;
  logic [31:0] latch_addr;
  logic [31:0] latch_data;
  logic        latch_write;

  always @(posedge clk or negedge rst_n) begin
    if(!rst_n) begin
      state <= IDLE;
      ahb_vif.hready <= 1;
      apb_vif.psel <= 0;
      apb_vif.penable <= 0;
    end else begin
      case(state)
        IDLE: begin
        // Detect AHB Transfer
          if(ahb_vif.htrans == 2) begin 
            latch_addr <= ahb_vif.haddr;
            latch_write <= ahb_vif.hwrite;
            ahb_vif.hready <= 0; // Hold AHB
            state <= SETUP;
          end
        end
        SETUP: begin
          // APB Setup Phase
          apb_vif.psel <= 1;
          apb_vif.paddr <= latch_addr;
          apb_vif.pwrite <= latch_write;
          if(latch_write) begin
            apb_vif.pwdata <= ahb_vif.hwdata; // Capture AHB Data
            latch_data <= ahb_vif.hwdata;
          end
          state <= ACCESS;
        end
        ACCESS: begin
          // APB Access Phase
          apb_vif.penable <= 1;
          if(apb_vif.pready) begin
            // Transfer done
            if(!latch_write) ahb_vif.hrdata <= apb_vif.prdata;
            
            ahb_vif.hready <= 1; // Release AHB
            apb_vif.psel <= 0;
            apb_vif.penable <= 0;
            state <= IDLE;
          end
        end
      endcase
    end
  end
  // =======================================================

  initial begin
    uvm_config_db#(virtual ahb_if)::set(null, "*", "ahb_vif", ahb_vif);
    uvm_config_db#(virtual apb_if)::set(null, "*", "apb_vif", apb_vif);
    run_test("simple_test");
  end

endmodule
