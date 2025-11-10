class spi_sequence_item extends uvm_sequence_item;

    rand bit tx_neg;
    rand bit lsb;
    rand int char_len;
    rand bit [127:0]data;
    bit [127:0]miso_data_neg;
    bit [127:0]miso_data_pos;
    bit [127:0]mosi_data_neg;
    bit [127:0]mosi_data_pos;
    rand bit loopback;
    

    `uvm_object_utils_begin(spi_sequence_item)
        `uvm_field_int    (tx_neg ,UVM_ALL_ON) 
        `uvm_field_int    (lsb ,UVM_ALL_ON) 
        `uvm_field_int    (char_len ,UVM_ALL_ON) 
        `uvm_field_int    (data ,UVM_ALL_ON) 
    `uvm_object_utils_end

    function new(string name = "spi_sequence_item");
        super.new(name);
    endfunction 

endclass
