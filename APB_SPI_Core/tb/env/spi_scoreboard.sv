`uvm_analysis_imp_decl(_apb_mnt2scb)
`uvm_analysis_imp_decl(_spi_mnt2scb)


class spi_scoreboard extends uvm_scoreboard;
    `uvm_component_utils(spi_scoreboard)

    uvm_analysis_imp_apb_mnt2scb #(apb_sequence_item,spi_scoreboard) apb_mnt2scb_imp;
    uvm_analysis_imp_spi_mnt2scb #(spi_sequence_item,spi_scoreboard) spi_mnt2scb_imp;

    SpiRegisterBlock_type reg_blk;

    bit [127:0]Tx_exp_data;
    bit [127:0]Rx_cap_data;
    bit [127:0]mosi_cap_data;
    bit [127:0]miso_exp_data;

    bit [127:0]miso_data_neg;
    bit [127:0]miso_data_pos;
    bit loopback;

    int total_test, passed, failed;

    apb_sequence_item Rx_data_items[$];
    apb_sequence_item Rx_data;

    function new(string name = "spi_scoreboard", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_scoreboard is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_scoreboard build phase started..",UVM_DEBUG)        
        apb_mnt2scb_imp=new("apb_mnt2scb_imp", this);
        spi_mnt2scb_imp=new("spi_mnt2scb_imp", this);
        `uvm_info(get_type_name(),"spi_scoreboard build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_scoreboard connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_scoreboard connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_scoreboard run phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_scoreboard run phase ended..",UVM_DEBUG)
    endtask

    virtual function void write_apb_mnt2scb(apb_sequence_item item);
        `uvm_info(get_type_name(),"Data received from apb_mnt to spi_scoreboard ..",UVM_HIGH)
        if(!item.PRESETn) begin
            Rx_data_items.delete(); 
            Tx_exp_data   = 'b0;
            Rx_cap_data   = 'b0;
            mosi_cap_data = 'b0;
            miso_exp_data = 'b0;
            miso_data_neg = 'b0;
            miso_data_pos = 'b0;
        end
        else begin
            if(item.PADDR < 'h10) begin
                Rx_data_items.push_front(item);
            end
            if(Rx_data_items.size() == 4) begin
                compare_miso_data(item);
                //`uvm_info(get_type_name(),$sformatf("loopback = %d",loopback),UVM_MEDIUM)
                if(loopback) compare_lbk();
            end
        end
    endfunction

    function compare_miso_data(apb_sequence_item item);
        for(int i=1; i<=4; i++) begin
            Rx_data = Rx_data_items.pop_back();
            Rx_cap_data[Rx_data.PADDR*8 +: 32] = Rx_data.PRDATA;
        end  

        Rx_cap_data = index_part_sel_data(Rx_cap_data);
        if(reg_blk.CTRL.LSB.value[0] == 0) begin              // If MSB is selected, MSB will transmit first
            if(reg_blk.CTRL.Tx_NEG.value[0] == 0) begin       // If the tx at posedge is selected, sampled at negedge 
                //Rx_cap_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                miso_exp_data = index_part_sel_data(miso_data_neg);
                if(Rx_cap_data == miso_exp_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data))
                    find_bit_error(.exp_data(miso_exp_data), .cap_data(Rx_cap_data), .sig_name("miso_pad_i"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
            else begin                                        // If the tx at negedge is selected, sampled at posedge
                //Rx_cap_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                miso_exp_data = index_part_sel_data(miso_data_pos);
                if(Rx_cap_data == miso_exp_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data))           
                    find_bit_error(.exp_data(miso_exp_data), .cap_data(Rx_cap_data), .sig_name("miso_pad_i"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
        end
        else begin                                            // If LSB is selected, LSB will transmit first                        
            if(reg_blk.CTRL.Tx_NEG.value[0] == 0) begin       // If the tx at posedge is selected, sampled at negedge 
                //Rx_cap_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                miso_exp_data = index_part_sel_data(packed_array_reverse(miso_data_neg));
                if(Rx_cap_data == miso_exp_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data))
                    find_bit_error(.exp_data(miso_exp_data), .cap_data(Rx_cap_data), .sig_name("miso_pad_i"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
            else begin                                        // If the tx at negedge is selected, sampled at posedge
                //Rx_cap_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                miso_exp_data = index_part_sel_data(packed_array_reverse(miso_data_pos));
                if(Rx_cap_data == miso_exp_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED miso_pad_i = %0h, CAPTURED miso_pad_i = %0h",miso_exp_data, Rx_cap_data))          
                    find_bit_error(.exp_data(miso_exp_data), .cap_data(Rx_cap_data), .sig_name("miso_pad_i"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
        end       
    endfunction

    function compare_lbk();
        if(Rx_cap_data == Tx_exp_data)begin
            `uvm_info(get_type_name(),$sformatf("PASSED:: loopback ::EXPECTED Rx_DATA = %0h, CAPTURED Rx_DATA = %0h", Tx_exp_data, Rx_cap_data),UVM_MEDIUM)
            passed++;
        end
        else begin
            $display("==========================================================="); 
            `uvm_error(get_type_name(),$sformatf("FAILED:: loopback :: EXPECTED Rx_DATA = %0h, CAPTURED Rx_DATA= %0h", Tx_exp_data, Rx_cap_data))
            find_bit_error(.exp_data(Tx_exp_data), .cap_data(Rx_cap_data), .sig_name("Rx_DATA"));
            `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                   reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
            $display("==========================================================="); 
            failed++;
        end
    endfunction

    virtual function void write_spi_mnt2scb(spi_sequence_item item);
        `uvm_info(get_type_name(),"Data received from spi_mnt to spi_scoreboard ..",UVM_HIGH)
        //$display("MISO AND MOSI DATA Captured AT SCB: miso_data_pos = %0h, miso_data_neg = %0h, mosi_data_pos = %0h, mosi_data_neg = %0h ", item.miso_data_pos, item.miso_data_neg, item.mosi_data_pos, item.mosi_data_neg);
        miso_data_pos = item.miso_data_pos; 
        miso_data_neg = item.miso_data_neg; 
        loopback = item.loopback;
        compare_mosi_data(item);
    endfunction 

    function compare_mosi_data(spi_sequence_item item);
        Tx_exp_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
        if(reg_blk.CTRL.LSB.value[0] == 0) begin              // If MSB is selected, MSB will transmit first
            if(reg_blk.CTRL.Tx_NEG.value[0] == 0) begin       // If the tx at posedge is selected, sampled at negedge 
                //Tx_exp_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                mosi_cap_data = index_part_sel_data(item.mosi_data_neg);
                if(Tx_exp_data == mosi_cap_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data))
                    find_bit_error(.exp_data(Tx_exp_data), .cap_data(mosi_cap_data), .sig_name("mosi_pad_o"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
            else begin                                        // If the tx at negedge is selected, sampled at posedge
                //Tx_exp_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                mosi_cap_data = index_part_sel_data(item.mosi_data_pos);
                if(Tx_exp_data == mosi_cap_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data))            
                    find_bit_error(.exp_data(Tx_exp_data), .cap_data(mosi_cap_data), .sig_name("mosi_pad_o"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
        end
        else begin                                            // If LSB is selected, LSB will transmit first                        
            if(reg_blk.CTRL.Tx_NEG.value[0] == 0) begin       // If the tx at posedge is selected, sampled at negedge 
                //Tx_exp_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                mosi_cap_data = index_part_sel_data(packed_array_reverse(item.mosi_data_neg));
                if(Tx_exp_data == mosi_cap_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data))
                    find_bit_error(.exp_data(Tx_exp_data), .cap_data(mosi_cap_data), .sig_name("mosi_pad_o"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
            else begin                                        // If the tx at negedge is selected, sampled at posedge
                //Tx_exp_data = index_part_sel_data({reg_blk.RxTx3.RxTx.value[31:0],reg_blk.RxTx2.RxTx.value[31:0],reg_blk.RxTx1.RxTx.value[31:0],reg_blk.RxTx0.RxTx.value[31:0]});
                mosi_cap_data = index_part_sel_data(packed_array_reverse(item.mosi_data_pos));
                if(Tx_exp_data == mosi_cap_data)begin
                    `uvm_info(get_type_name(),$sformatf("PASSED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data),UVM_MEDIUM)
                    passed++;
                end
                else begin
                    $display("==========================================================="); 
                    `uvm_error(get_type_name(),$sformatf("FAILED:: EXPECTED mosi_pad_o = %0h, CAPTURED mosi_pad_o = %0h", Tx_exp_data, mosi_cap_data))            
                    find_bit_error(.exp_data(Tx_exp_data), .cap_data(mosi_cap_data), .sig_name("mosi_pad_o"));
                    `uvm_info(get_type_name(),$sformatf("FAILED:: LSB = %b, Tx_NEG = %b, Rx_NEG = %b, CHAR_LEN = %0d, DIVIDER = %d, SS = %0h",reg_blk.CTRL.LSB.value[0], reg_blk.CTRL.Tx_NEG.value[0], 
                                                                           reg_blk.CTRL.Rx_NEG.value[0], reg_blk.CTRL.CHAR_LEN.value[6:0], reg_blk.DIVIDER.DIVIDER.value[15:0], reg_blk.SS.SS.value[7:0]),UVM_NONE)
                    $display("==========================================================="); 
                    failed++;
                end
            end
        end
    endfunction

    function find_bit_error(bit[127:0]exp_data, bit[127:0]cap_data, string sig_name);
        int msb;
        msb = reg_blk.CTRL.CHAR_LEN.value == 0 ? 128 : reg_blk.CTRL.CHAR_LEN.value ;     
        for(int i=0; i<msb; i++)begin
           if(exp_data[i] != cap_data[i]) `uvm_error(get_type_name(),$sformatf("FAILED::DATA MISS MATCH:: EXPECTED %s[%0d] = %b, CAPTURED %s[%0d] = %b", sig_name, i, exp_data[i],sig_name, i, cap_data[i]))
        end
    endfunction

    function bit [127:0]index_part_sel_data( bit [127:0] data);
        int msb;
        msb = reg_blk.CTRL.CHAR_LEN.value == 0 ? 128 : reg_blk.CTRL.CHAR_LEN.value ; 
        data = data << (128 - msb);
        `uvm_info(get_type_name(),$sformatf(" msb=%0h, 128-msb = %0h, data << (128 - msb);  = %0h",msb,128-msb, data),UVM_HIGH)
        data = data >> (128 - msb);     
        `uvm_info(get_type_name(),$sformatf(" msb=%0h, 128-msb = %0h, data >> (128 - msb);  = %0h",msb,128-msb, data),UVM_HIGH)
        return data;
    endfunction

    function bit [127:0]packed_array_reverse( bit [127:0] data);
        int index=0;
        bit [127:0] store_data=0;
        int msb;
        `uvm_info(get_type_name(),$sformatf("packed_array_reverse Function called"),UVM_HIGH)
        msb = reg_blk.CTRL.CHAR_LEN.value == 0 ? 128 : reg_blk.CTRL.CHAR_LEN.value ;     
        for(int i = msb-1; i>=0; i--) begin
            store_data[i]=data[index];
            index++;
        end
        `uvm_info(get_type_name(),$sformatf(" Previous Value = %0h, Reversed Value =%0h", data, store_data),UVM_HIGH)
        return store_data;
    endfunction

    function void report_phase(uvm_phase phase);
    	uvm_report_server svr;
    	super.report_phase(phase);
    	svr = uvm_report_server::get_server();
    
        if(svr.get_severity_count(UVM_ERROR)== 0) begin
            `uvm_info(get_type_name(), "--------------------------------------", UVM_NONE)
            `uvm_info(get_type_name(), "----             PASSED           ----", UVM_NONE)
            `uvm_info(get_type_name(), "--------------------------------------", UVM_NONE)
        end
        else begin
            `uvm_info(get_type_name(), "--------------------------------------", UVM_NONE)
            `uvm_info(get_type_name(), "----             FAILED           ----", UVM_NONE)
            `uvm_info(get_type_name(), "--------------------------------------", UVM_NONE)
        end
        `uvm_info(get_type_name(),$sformatf("Total Test        = %0d", passed+failed),UVM_NONE)
        `uvm_info(get_type_name(),$sformatf("Total Test Passed = %0d", passed),UVM_NONE)
        `uvm_info(get_type_name(),$sformatf("Total Test Failed = %0d", failed),UVM_NONE)
    endfunction     

endclass


