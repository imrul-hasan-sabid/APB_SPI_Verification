interface spi_interface(input wire PCLK);

    logic                            PRESETN;    //  input     
    logic [4:0]                      PADDR;      //  input    
    logic [31:0]                     PWDATA;     //  input   
    logic [31:0]                     PRDATA;     //  output     
    logic                            PWRITE;     //  input      
    logic                            PSEL;       //  input      
    logic                            PENABLE;    //  input       
    logic                            PREADY;     //  output        
    logic                            PSLVERR;    //  output     
    logic                            IRQ;        //  output      
                                                 
    // SPI signals
    logic           [`SPI_SS_NB-1:0] ss_pad_o;   //  output    
    logic                            sclk_pad_o; //  output
    logic                            mosi_pad_o; //  output
    logic                            miso_pad_i; //  input    

    // Class veriables
    logic go_bsy;                            

endinterface
