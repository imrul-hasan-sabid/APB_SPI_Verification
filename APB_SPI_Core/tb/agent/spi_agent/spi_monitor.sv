class spi_monitor extends uvm_monitor;
    `uvm_component_utils(spi_monitor)

    uvm_analysis_port#(spi_sequence_item) spi_mnt2scb_port;     
    spi_sequence_item send_item, lpbk_item;
    SpiRegisterBlock_type spi_reg_blk;
    
    virtual spi_interface vif;    

    bit [127:0]miso_data_neg;
    bit [127:0]miso_data_pos;
    bit [127:0]mosi_data_neg;
    bit [127:0]mosi_data_pos;
    
    real sclk_freq, prev_time;
    real exp_sclk_freq, freq_diff;
    
    function new(string name = "spi_monitor", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_monitor is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_monitor build phase started..",UVM_DEBUG)   
        spi_mnt2scb_port = new("spi_mnt2scb_port",this);
        `uvm_info(get_type_name(),"spi_monitor build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_monitor connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_monitor connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_monitor run phase started..",UVM_DEBUG)        
        fork
            forever begin
                @(posedge vif.sclk_pad_o);
                miso_data_pos = miso_data_pos << 1;
                miso_data_pos[0] = vif.miso_pad_i;
                mosi_data_pos = mosi_data_pos << 1;
                mosi_data_pos[0] = vif.mosi_pad_o;
                // capturing time at posedge
                prev_time = $realtime*1e-9;
                @(negedge vif.sclk_pad_o);
                miso_data_neg = miso_data_neg << 1;
                miso_data_neg[0] = vif.miso_pad_i;
                mosi_data_neg = mosi_data_neg << 1;
                mosi_data_neg[0] = vif.mosi_pad_o;
                //checking the sclk frequency 
                sclk_freq = 1/(2.0*(($realtime*1e-9) - prev_time)); 
                exp_sclk_freq = 100e6/((spi_reg_blk.DIVIDER.DIVIDER.value[15:0]+1)*2.0);
                checkValue(exp_sclk_freq, sclk_freq, 5);
                //checking salve select
                for(int i=0; i<=7; i++) begin
                    if(spi_reg_blk.SS.SS.value[i]) begin
                        assert(!vif.ss_pad_o[i]) else `uvm_fatal(get_type_name(),$sformatf("Slave Select is wrong :: spi_reg_blk.SS.SS.value[%d] = %b, vif.ss_pad_o[%d] = %b", i, spi_reg_blk.SS.SS.value[i], i, vif.ss_pad_o[i]));
                    end
                    else begin
                        assert(vif .ss_pad_o[i]) else `uvm_fatal(get_type_name(),$sformatf("Slave Select is wrong :: spi_reg_blk.SS.SS.value[%d] = %b, vif.ss_pad_o[%d] = %b", i, spi_reg_blk.SS.SS.value[i], i, vif.ss_pad_o[i])); 
                    end
                end                
            end
            forever begin  
                 @(negedge vif.sclk_pad_o);
                 wait(vif.ss_pad_o == 8'hFF);
                 if(vif.PRESETN) begin
                    //$display("MISO AND MOSI DATA Captured: miso_data_pos = %0h, miso_data_neg = %0h, mosi_data_pos = %0h, mosi_data_neg = %0h ", miso_data_pos, miso_data_neg, mosi_data_pos, mosi_data_neg);
                    //$display("MISO AND MOSI DATA Captured: miso_data_pos = %0b, miso_data_neg = %0b, mosi_data_pos = %0b, mosi_data_neg = %0b ", miso_data_pos, miso_data_neg, mosi_data_pos, mosi_data_neg);
                    send_item = spi_sequence_item::type_id::create("send_item");
                    send_item.miso_data_neg = miso_data_neg; 
                    send_item.miso_data_pos = miso_data_pos; 
                    send_item.mosi_data_neg = mosi_data_neg; 
                    send_item.mosi_data_pos = mosi_data_pos; 
                    send_item.loopback = lpbk_item.loopback;            
                    //`uvm_info(get_type_name(),$sformatf("item.loopback = %b, loopback = %b", send_item.loopback,  lpbk_item.loopback),UVM_MEDIUM)
                    `uvm_info(get_type_name(),"Sending item to scoreboard ",UVM_HIGH)
                    spi_mnt2scb_port.write(send_item);
                    miso_data_neg = 'h0;
                    miso_data_pos = 'h0;
                    mosi_data_neg = 'h0;
                    mosi_data_pos = 'h0;
                    sclk_freq     = 0.0;
                 end
            end
        join
        `uvm_info(get_type_name(),"spi_monitor run phase ended..",UVM_DEBUG)
    endtask

    function real abs(real data);
        data = data < 0.0 ? data*(-1) : data;
        return data;
    endfunction

    // checkValue
    task checkValue; // Check value using absolute tolerance
        input expected, actual, reltol;
        reg [8*80:0] description;
        real expected, actual, reltol, error;
        bit fails;
        begin
            error = abs(actual - expected);
            fails = error > ((reltol/100)*expected);
            assert(fails == 0) else `uvm_fatal(get_type_name(),$sformatf("SCLK frequency don't match, EXPECTED frequency = %0e, CAPTURED frequency = %0e, ERROR = %0e", expected, actual, error));            
        end
    endtask

endclass



