
// Code your testbench here
// or browse Examples
class apb_coverage extends uvm_subscriber#(apb_sequence_item);
    `uvm_component_utils(apb_coverage)

    apb_sequence_item apb_item;

    bit [31:0] addr;
    bit [31:0] wdata;
    bit [31:0] rdata;
    bit wr, psel, penable, pready, PRESETn, slave_err;
    bit [6:0] char_len;
    bit ie;
    bit ass;
    bit tx_neg;
    bit rx_neg;
    bit go_bsy;
    bit lsb;
    bit [31:0]TxRx0;
    bit [31:0]TxRx1;
    bit [31:0]TxRx2;
    bit [31:0]TxRx3;
    bit [15:0]divider;
    bit [7:0]ss;
    bit reserve;
    bit [17:0] reserve0;

    covergroup apb_bus_cov;
	option.per_instance = 1;
	// APB register addresses
    	ADDR: coverpoint addr {
            bins TxRx0   = {32'h00};
            bins TxRx1   = {32'h04};
            bins TxRx2   = {32'h08};
            bins TxRx3   = {32'h0c};
            bins CTRL    = {32'h10};
            bins DIVIDER = {32'h14};
            bins SS      = {32'h18};
        }
	// APB BUS signals
        WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }

        SEL: coverpoint psel{ 
            bins select = {1}; 
            bins not_select = {0};
        }

      	ENABLE: coverpoint penable{ 
            bins enable = {1}; 
            bins not_enable = {0};
        }

      	READY: coverpoint pready{
            bins ready = {1}; 
            bins not_ready = {0};
        }
        
      	RESET: coverpoint PRESETn{ 
            bins reset_enable = {0}; 
            bins reset_disable = {1};
        }

        SLAVE_ERR: coverpoint slave_err{
            bins err_deactive = {0};
            ignore_bins err_active = {1}; 
        }
        
        WR_ADDR: cross WR, ADDR, SEL, ENABLE, READY, SLAVE_ERR{
            ignore_bins access_phase = (binsof(SEL.not_select) || binsof(ENABLE.not_enable) || binsof(READY.not_ready)) && binsof(ADDR) && binsof(WR); 
        } 
    endgroup
   
    covergroup TxRx0_cov;
	option.per_instance = 1;
      	WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }     
      
        TxRx : coverpoint TxRx0{
	    bins data[8]  = {[0:$]};
	    bins pattern[4] = {{8{4'b1010}}, {8{4'b0101}}, {8{4'hF}}, 32'b0}; //{8{4'b1010}, 8{4'b0101}, 8{4'hF}, 32'b0};
        }
      
       	wr_TxRx: cross WR, TxRx;      
    endgroup   

    covergroup TxRx1_cov;
	option.per_instance = 1;
      	WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }     
      
        TxRx : coverpoint TxRx1{
            bins data[8] = {[0:$]};
	    bins pattern[4] = {{8{4'b1010}}, {8{4'b0101}}, {8{4'hF}}, 32'b0}; //{8{4'b1010}, 8{4'b0101}, 8{4'hF}, 32'b0};          
        }
      
       	wr_TxRx: cross WR, TxRx;  
    endgroup   

    covergroup TxRx2_cov;
	option.per_instance = 1;
      	WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }     
      
        TxRx : coverpoint TxRx2{
            bins data[8] = {[0:$]};
          bins pattern[4] = {{8{4'b1010}}, {8{4'b0101}}, {8{4'hF}}, 32'b0}; //{8{4'b1010}, 8{4'b0101}, 8{4'hF}, 32'b0};          
        }
      
       	wr_TxRx: cross WR, TxRx;  
    endgroup   

    covergroup TxRx3_cov;
	option.per_instance = 1;
      	WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }     
      
        TxRx : coverpoint TxRx3{
            bins data[8] = {[0:$]};
          bins pattern[4] = {{8{4'b1010}}, {8{4'b0101}}, {8{4'hF}}, 32'b0}; //{8{4'b1010}, 8{4'b0101}, 8{4'hF}, 32'b0};          
        }
      
       	wr_TxRx: cross WR, TxRx;  
    endgroup   

    covergroup CTRL_cov;
	option.per_instance = 1;
        WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }
        
        CHAR_LEN: coverpoint char_len{ 
            bins len[] = {[0:$]};
        }
        
        IE: coverpoint ie{ 
            bins ie_high = {1}; 
            bins ie_low = {0};
        }
        
        Tx_NEG: coverpoint tx_neg{ 
            bins tx_neg_high = {1}; 
            bins tx_neg_low = {0};
        }
        
        Rx_NEG: coverpoint rx_neg{ 
            bins rx_neg_high = {1}; 
            bins rx_neg_low= {0};
        }
        
        ASS: coverpoint ass{ 
            bins ass_high = {1}; 
            bins ass_low = {0};
        }
        
        GO_BSY: coverpoint go_bsy{ 
            bins go_high = {1}; 
        }
        
        LSB: coverpoint lsb{ 
            bins lsb_high = {1}; 
            bins lsb_low = {1};
        }  

        WR_CHAR_LEN: cross WR, CHAR_LEN;
        WR_IE: cross WR, IE;
        WR_Tx_NEG: cross WR, Tx_NEG;
        WR_Rx_NEG: cross WR, Rx_NEG;
        WR_ASS: cross WR, ASS;
        WR_GO_BSY: cross WR, GO_BSY;
        WR_LSB: cross WR, LSB;
      
    endgroup

    covergroup DIVIDER_cov;
	option.per_instance = 1;
        WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        }      
        
        DIVIDER: coverpoint divider{ 
          bins high_freq[] = {[0:100]};
          bins low_freq = {[20000:60000]};
        }
        
        WR_DIVIDER: cross WR, DIVIDER;
    endgroup

    covergroup SS_cov;
	option.per_instance = 1;
      	WR: coverpoint wr{ 
            bins write = {1};
            bins read = {0};
        } 
      
        SS: coverpoint ss{ 
            bins slave_select1 = {8'b00000001};
            bins slave_select2 = {8'b00000010};
            bins slave_select3 = {8'b00000100};
            bins slave_select4 = {8'b00001000};
            bins slave_select5 = {8'b00010000};
            bins slave_select6 = {8'b00100000};
            bins slave_select7 = {8'b01000000};
            bins slave_select8 = {8'b10000000};
            bins df_ss = default;
        }
      
        wr_ss: cross WR, SS;
    endgroup

    covergroup config_combination_cov;
	option.per_instance = 1;
        // APB register fields
        CHAR_LEN: coverpoint char_len{ 
            bins len[] = {[0:$]};
        }
        
        IE: coverpoint ie{ 
            bins ie_high = {1}; 
            bins ie_low = {0};
        }
        
        Tx_NEG: coverpoint tx_neg{ 
            bins tx_neg_high = {1}; 
            bins tx_neg_low = {0};
        }
        
        Rx_NEG: coverpoint rx_neg{ 
            bins rx_neg_high = {1}; 
            bins rx_neg_low= {0};
        }
        
        ASS: coverpoint ass{ 
            bins ass_high = {1}; 
            bins ass_low = {0};
        }
        
        GO_BSY: coverpoint go_bsy{ 
            bins go_high = {1}; 
        }
        
        LSB: coverpoint lsb{ 
            bins lsb_high = {1}; 
            bins lsb_low = {1};
        } 
    
        SPI_Modes: cross IE, Tx_NEG, Rx_NEG, ASS, GO_BSY, CHAR_LEN, LSB{
          ignore_bins ignore_Tx_Rx_low = binsof(Tx_NEG.tx_neg_low) &&  binsof(Rx_NEG.rx_neg_low) && binsof(GO_BSY) && binsof(IE) && binsof(ASS) && binsof(CHAR_LEN) && binsof(LSB); // && binsof(DIVIDER) intersect{[256:$]}; 
          ignore_bins ignore_Tx_Rx_high = binsof(Tx_NEG.tx_neg_high) &&  binsof(Rx_NEG.rx_neg_high)&& binsof(GO_BSY) && binsof(IE) && binsof(ASS) && binsof(CHAR_LEN) && binsof(LSB); // && binsof(DIVIDER) intersect{[256:$]}; 
        }
        
        //Mode2: cross IE, Tx_NEG, Rx_NEG, ASS, GO_BSY, CHAR_LEN, LSB{
        //  ignore_bins ignore_mode1 = binsof(Tx_NEG) intersect{1} &&  binsof(Rx_NEG) intersect{0} || binsof(GO_BSY) intersect{0}; // && binsof(DIVIDER) intersect{[255:$]};
        //}  
        
    endgroup

    function new(string name="apb_coverage", uvm_component parent = null);
        super.new(name, parent);
        `uvm_info(get_type_name(),"apb_coverage is created..",UVM_DEBUG)
        apb_bus_cov     = new();
        TxRx0_cov   = new();
        TxRx1_cov   = new();
        TxRx2_cov   = new();
        TxRx3_cov   = new();
        CTRL_cov    = new();
        DIVIDER_cov = new();
        SS_cov      = new();         
        config_combination_cov = new();
    endfunction

    function void build_phase(uvm_phase phase);
        //super.build_phase(phase);
        `uvm_info(get_type_name(),"apb_coverage build phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"apb_coverage build phase ended..",UVM_DEBUG)
    endfunction

    virtual function void write(apb_sequence_item t);
        //`uvm_info(get_type_name(),"coverage item is received..",UVM_MEDIUM)
        //t.print();
        PRESETn   = t.PRESETn;
        addr      = t.PADDR;
        wdata     = t.PWDATA;
        rdata     = t.PRDATA;
        wr        = t.wr;
        psel      = t.psel;
        penable   = t.penable;
        pready    = t.pready;
        slave_err = t.PSLVERR;

	apb_bus_cov.sample();
        if(PRESETn)begin
            if(t.PADDR == 32'h0) begin 
	        TxRx0 = wr ? wdata : rdata;
	        TxRx0_cov.sample();
                //`uvm_info(get_type_name(),"TxRx0_cov.sample() is called..",UVM_MEDIUM)
	    end		
	    if(t.PADDR == 32'h4) begin 
	        TxRx1 = wr ? wdata : rdata;
	        TxRx1_cov.sample(); 
                //`uvm_info(get_type_name(),"TxRx1_cov.sample() is called..",UVM_MEDIUM)
	    end		
	    if(t.PADDR == 32'h8) begin 
	        TxRx2 = wr ? wdata : rdata;
	        TxRx2_cov.sample(); 
                //`uvm_info(get_type_name(),"TxRx2_cov.sample() is called..",UVM_MEDIUM)
	    end		
	    if(t.PADDR == 32'hc) begin 
	        TxRx3 = wr ? wdata : rdata;
	        TxRx3_cov.sample(); 
                //`uvm_info(get_type_name(),"TxRx3_cov.sample() is called..",UVM_MEDIUM)
  	    end		
	    if(t.PADDR == 32'h10) begin 
	        {reserve0,ass,ie,lsb,tx_neg,rx_neg,go_bsy,reserve,char_len} = wr ? wdata : rdata;
	        CTRL_cov.sample(); 
                if(!wr && go_bsy) config_combination_cov.sample();
  	    end		
	    if(t.PADDR == 32'h14) begin 
	        divider = wr ? wdata[15:0] : rdata[15:0];
	        DIVIDER_cov.sample(); 
  	    end
	    if(t.PADDR == 32'h18) begin 
	        ss = wr ? wdata[7:0] : rdata[7:0];
	        SS_cov.sample(); 
  	    end
        end
    endfunction

endclass

