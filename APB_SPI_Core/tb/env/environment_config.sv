class environment_config extends uvm_object;
    `uvm_object_utils(environment_config)
    bit has_scoreboard;
  
    function new(string name="environment_config");
        super.new(name);
    endfunction
  
endclass
