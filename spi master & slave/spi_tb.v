`timescale 1ns/1ps

module spi_tb;

reg clk;
reg rst;

reg start;

reg [7:0] master_tx;
reg [7:0] slave_tx;

wire [7:0] master_rx;
wire [7:0] slave_rx;

wire sclk;
wire mosi;
wire miso;
wire cs;

wire busy;
wire master_done;
wire slave_done;


//==========================================================
// SPI Master
//==========================================================

spi_master #(
    .CLK_DIV(2)
) master (

    .clk(clk),
    .rst(rst),

    .start(start),

    .tx_data(master_tx),

    .miso(miso),

    .sclk(sclk),
    .mosi(mosi),
    .cs(cs),

    .rx_data(master_rx),

    .busy(busy),
    .done(master_done)

);


//==========================================================
// SPI Slave
//==========================================================

spi_slave slave (

    .clk(clk),
    .rst(rst),

    .sclk(sclk),
    .cs(cs),
    .mosi(mosi),

    .miso(miso),

    .tx_data(slave_tx),

    .rx_data(slave_rx),

    .done(slave_done)

);


//==========================================================
// System Clock
//==========================================================

initial begin

    clk = 0;

    forever #5 clk = ~clk;

end


//==========================================================
// Test Sequence
//==========================================================

initial begin

    $display("============================================");
    $display("        SPI MASTER AND SLAVE TEST");
    $display("============================================");

    rst = 1;

    start    = 0;

    master_tx = 8'hA5;
    slave_tx  = 8'h3C;

    #20;

    rst = 0;

    // Start SPI transaction
    @(posedge clk);

    start = 1;

    @(posedge clk);

    start = 0;

    // Wait for transfer
    wait(master_done);

    #20;

    $display("--------------------------------------------");
    $display("Master transmitted = %h", master_tx);
    $display("Slave received     = %h", slave_rx);

    $display("Slave transmitted  = %h", slave_tx);
    $display("Master received    = %h", master_rx);

    $display("--------------------------------------------");

    #50;

    $display("        SIMULATION COMPLETE");
    $display("============================================");

    $finish;

end

endmodule