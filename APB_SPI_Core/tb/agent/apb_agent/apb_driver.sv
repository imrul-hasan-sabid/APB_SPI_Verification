class apb_driver extends uvm_driver#(apb_sequence_item);
    `uvm_component_utils(apb_driver)
    
    virtual spi_interface vif;    
    apb_sequence_item item, d2m;

    function new(string name = "apb_driver", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"apb_driver is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"apb_driver build phase started..",UVM_DEBUG) 
        d2m = apb_sequence_item::type_id::create("d2m");
        `uvm_info(get_type_name(),"apb_driver build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"apb_driver connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"apb_driver connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"apb_driver run phase started..",UVM_DEBUG)  
        forever begin
            seq_item_port.get_next_item(item);
            `uvm_info(get_type_name()," RECEIVED ITEM",UVM_HIGH)
            d2m.go_bsy = item.go_bsy;
            if(item.PRESETn) reset(); 
            else begin
                if(item.wr) apb_write(item);
                else apb_read(item);
            end        
            seq_item_port.item_done();        
        end
        `uvm_info(get_type_name(),"apb_driver run phase ended..",UVM_DEBUG)
    endtask

    task reset();
        `uvm_info(get_type_name()," APB RESET TASK CALLED",UVM_HIGH)
        vif.PRESETN    = 0;
        vif.PADDR      = 0;   
        vif.PSEL       = 0; 
        vif.PWDATA     = 0; 
        vif.PWRITE     = 0;
        vif.PENABLE    = 0;
        vif.miso_pad_i = 0;
        @(negedge vif.PCLK);
        vif.PRESETN    = 1;
    endtask

    task apb_write(apb_sequence_item item);
        `uvm_info(get_type_name()," APB WRITE TASK CALLED",UVM_HIGH)

        vif.PWRITE     = 1;
        vif.PSEL       = 1; 
        vif.PADDR      = item.PADDR;
        vif.PENABLE    = 0;
        vif.PWDATA     = item.PWDATA; 
        @(negedge vif.PCLK);
        vif.PENABLE    = 1;
        while(!vif.PREADY) @(negedge vif.PCLK); 
        item.PADDR = vif.PADDR;
        item.PWDATA = vif.PWDATA;
        item.wr = 1'b1;
        @(negedge vif.PCLK);
        vif.PADDR      = 0;   
        vif.PSEL       = 0; 
        vif.PWDATA     = 0; 
        vif.PWRITE     = 0;
        vif.PENABLE    = 0;
    endtask

    task apb_read(apb_sequence_item item);
        `uvm_info(get_type_name()," APB READ TASK CALLED",UVM_HIGH)
        vif.PWRITE     = 0;
        vif.PSEL       = 1; 
        vif.PADDR      = item.PADDR;
        vif.PENABLE    = 0;
        @(negedge vif.PCLK);
        vif.PENABLE    = 1;
        while(!vif.PREADY) @(negedge vif.PCLK); 
        item.PADDR = vif.PADDR;
        item.PRDATA = vif.PRDATA;
        item.wr = 1'b0;
        @(negedge vif.PCLK);
        vif.PADDR      = 0;   
        vif.PSEL       = 0; 
        vif.PWRITE     = 0;
        vif.PENABLE    = 0;    
    endtask
endclass


