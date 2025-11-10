class spi_base_sequence extends uvm_sequence#(spi_sequence_item);
    `uvm_object_utils(spi_base_sequence)

    spi_sequence_item spi_item;

    bit tx_neg;
    bit lsb;
    int char_len;
    bit [127:0]data;
    bit rnd;
    bit loopback;

    function new(string name = "spi_base_sequence");
        super.new(name);
    endfunction

    task body();
    endtask
    
endclass

class spi_miso_drive_sequence extends spi_base_sequence;
    `uvm_object_utils(spi_miso_drive_sequence)

    function new(string name = "spi_miso_drive_sequence");
        super.new(name);
    endfunction

    task body();
        `uvm_do_with(spi_item,{
                                spi_item.tx_neg == local::tx_neg;
                                spi_item.lsb    == local::lsb;
                                spi_item.char_len == local::char_len;
                                (rnd == 0) -> (spi_item.data == local::data);
                                spi_item.loopback == local::loopback;
                                })
    endtask
    
endclass



