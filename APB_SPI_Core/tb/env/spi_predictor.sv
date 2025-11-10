class spi_predictor extends uvm_component;
    `uvm_component_utils(spi_predictor)

    function new(string name = "spi_predictor", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_predictor is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_predictor build phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_predictor build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_predictor connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_predictor connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_predictor run phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_predictor run phase ended..",UVM_DEBUG)
    endtask
endclass

