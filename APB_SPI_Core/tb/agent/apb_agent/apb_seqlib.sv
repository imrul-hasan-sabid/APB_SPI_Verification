class apb_base_sequence extends uvm_sequence#(apb_sequence_item);
    `uvm_object_utils(apb_base_sequence)

    apb_sequence_item apb_item;
    bit rnd;
    bit [31:0]data;
    bit [31:0]addr;
    bit go_bsy;
    bit rnd_data;
    

    function new(string name = "apb_base_sequence");
        super.new(name);
    endfunction

    task body();
    endtask
    
endclass

class reset_sequence extends apb_base_sequence;
    `uvm_object_utils(reset_sequence)

    function new(string name = "reset_sequence");
        super.new(name);
    endfunction

    task body();
        `uvm_do_with(apb_item,{apb_item.PRESETn == 1;})
    endtask

endclass

class apb_write_sequence extends apb_base_sequence;
    `uvm_object_utils(apb_write_sequence)

    function new(string name = "apb_write_sequence");
        super.new(name);
    endfunction

    task body();
        `uvm_info(get_type_name()," APB WRITE SEQUENCE CALLED",UVM_DEBUG)
        
        `uvm_do_with(apb_item,{apb_item.PRESETn == 0;
                              apb_item.wr == 1;
                              (rnd == 0) -> apb_item.PADDR == local::addr;
                              (rnd_data == 0) -> apb_item.PWDATA == local::data;
                              apb_item.go_bsy == local::go_bsy;
                              })
    endtask
    
endclass

class apb_read_sequence extends apb_base_sequence;
    `uvm_object_utils(apb_read_sequence)

    function new(string name = "apb_read_sequence");
        super.new(name);
    endfunction

    task body();
        `uvm_info(get_type_name()," APB READ SEQUENCE CALLED",UVM_DEBUG)
        
        `uvm_do_with(apb_item,{apb_item.PRESETn == 0;
                              apb_item.wr == 0;
                              (rnd == 0) -> (apb_item.PADDR == local::addr);
                              apb_item.go_bsy == local::go_bsy;
                              })
    endtask        
    
endclass
