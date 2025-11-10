class spi_sequencer extends uvm_sequencer#(spi_sequence_item);
    `uvm_component_utils(spi_sequencer)

    function new(string name = "spi_sequencer", uvm_component parent = null );
        super.new(name, parent);
        `uvm_info(get_type_name(),"spi_sequencer is created..",UVM_DEBUG)
    endfunction 

    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info(get_type_name(),"spi_sequencer build phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_sequencer build phase ended..",UVM_DEBUG)
    endfunction

    function void connect_phase(uvm_phase phase);
        super.connect_phase(phase);
        `uvm_info(get_type_name(),"spi_sequencer connect phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_sequencer connect phase ended..",UVM_DEBUG)
    endfunction

    task run_phase(uvm_phase phase);
        super.run_phase(phase);
        `uvm_info(get_type_name(),"spi_sequencer run phase started..",UVM_DEBUG)        
        `uvm_info(get_type_name(),"spi_sequencer run phase ended..",UVM_DEBUG)
    endtask
endclass


