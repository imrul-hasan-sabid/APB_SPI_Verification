class apb_sequence_item extends uvm_sequence_item;
    
    rand bit wr;
    rand bit PRESETn;
    rand bit [31:0]PADDR;
    rand bit [31:0]PWDATA;
    bit      [31:0]PRDATA;
    bit            PSLVERR;
    bit psel, penable, pready, slave_err;
    rand bit go_bsy;
    
    `uvm_object_utils_begin(apb_sequence_item)
        `uvm_field_int    (wr ,UVM_ALL_ON) 
        `uvm_field_int    (PRESETn ,UVM_ALL_ON) 
        `uvm_field_int    (PADDR ,UVM_ALL_ON) 
        `uvm_field_int    (PWDATA ,UVM_ALL_ON) 
        `uvm_field_int    (PRDATA ,UVM_ALL_ON) 
        `uvm_field_int    (PSLVERR ,UVM_ALL_ON) 
    `uvm_object_utils_end


    function new(string name = "apb_sequence_item");
        super.new(name);
    endfunction 
    
    constraint address{   
                          32'h0<=PADDR; 
                          32'h18>=PADDR; 
                          PADDR%4 == 0; 
                      }

    constraint ctrl{
                      if(PADDR == 32'h10) {
                                              PWDATA[6:0] inside{[0:(2**7)-1]};
                                              PWDATA[7] == 0;
                                              PWDATA[10] == !PWDATA[9];
                                              PWDATA[31:14] == 0;
                                          }
                      solve PADDR before PWDATA;
                   }

    constraint divider{ 
                          PADDR == 32'h14 -> PWDATA inside{[0:(2**16)-1]};
                          solve PADDR before PWDATA; 
                      }

    constraint ss{ if(PADDR == 32'h18) {
                                          $countones(PWDATA[7:0]) == 1;
                                          PWDATA[31:8] == 0; 
                                       }
                   solve PADDR before PWDATA;                               
                 } 

endclass



