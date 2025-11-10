class spi_driver extends uvm_driver#(spi_sequence_item);
    `uvm_component_utils(spi_driver)

    virtual spi_interface vif;    
    spi_sequence_item item, lpbk_item;
    //bit loopback;

    function new(string name = "spi_driver", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_driver is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_driver build phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_driver build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_driver connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_driver connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_driver run phase started..",UVM_DEBUG)        
        forever begin
            seq_item_port.get_next_item(item);            
            // if mode1 is selected then one single bit will be driven erlier to the miso line
            //item.print();
            lpbk_item.loopback = item.loopback;
            //`uvm_info(get_type_name(),$sformatf("MISO DATA RECEIVED at SPI DRIVER, miso_data = %0h, item.loopback = %b, loopback = %b",item.data, item.loopback,  lpbk_item.loopback),UVM_MEDIUM)
            if(item.tx_neg == 1) begin
                `uvm_info(get_type_name(),"Data is driven in advance ",UVM_HIGH)        
                if(item.lsb == 0) begin
                    vif.miso_pad_i = item.char_len!=0 ? item.data[item.char_len-1] : item.data[128-1];  // if lsb is not selected and lthen (char_ln-1) indexed data will be driven 
                end
                else vif.miso_pad_i = item.data[0];                                      // if lsb is selected then 0 indexed data will be driven  
            end

            wait(vif.ss_pad_o != 8'hFF);                                                      // wait for slave select to become low
            `uvm_info(get_type_name(),"Transfer Started",UVM_HIGH)

            if(!item.lsb) begin                                              
                `uvm_info(get_type_name(),"MSB will be transmitted first",UVM_HIGH)
                for(int i=(item.char_len==0 ? 128 : item.char_len) - (1+item.tx_neg); i>=0; i--) begin  // if lsb is not selected then (char_ln-1-tx_neg) index will be the first data to be driven using this loop and next index will be decreasing
                    if(!item.tx_neg) @(posedge vif.sclk_pad_o);                                         // if tx_neg is not selected then data will be driven at posedge
                    else @(negedge vif.sclk_pad_o);                                                     // else at negedge                                                
                    vif.miso_pad_i = item.data[i];
                    //`uvm_info(get_type_name(),$sformatf("Data[%d] = %b",i,item.data[i]),UVM_HIGH)        
                end
            end
            else begin
                `uvm_info(get_type_name(),"LSB will be transmitted first",UVM_HIGH)
                for(int i=0+item.tx_neg; i<=(item.char_len==0 ? 128 : item.char_len) - 1; i++) begin   // if lsb is selected then (0+tx_neg) index will be the first data to be driven using this loop and next index will be increasing 
                    if(!item.tx_neg) @(posedge vif.sclk_pad_o);                                  // if tx_neg is not selected then data will be driven at posedge 
                    else @(negedge vif.sclk_pad_o);                                              // else at negedge                                              
                    vif.miso_pad_i = item.data[i];
                    //`uvm_info(get_type_name(),$sformatf("Data[%d] = %b",i,item.data[i]),UVM_HIGH)        
                end                
            end
            
            wait(vif.ss_pad_o == 8'hFF);                                                        // wait for slave select to become high
            `uvm_info(get_type_name(),"Transfer Ended",UVM_HIGH)            
            seq_item_port.item_done();
        end
        `uvm_info(get_type_name(),"spi_driver run phase ended..",UVM_DEBUG)
    endtask
endclass


