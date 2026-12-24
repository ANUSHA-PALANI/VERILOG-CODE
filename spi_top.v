module spi_top (
    input wire clk,
    input wire rst,
    input wire start,
    input wire [7:0] master_tx_data,
    input wire [7:0] slave_tx_data,

    output wire [7:0] master_rx_data,
    output wire [7:0] slave_rx_data,

    output wire master_done,
    output wire slave_valid
);

    wire sclk;
    wire mosi;
    wire miso;
    wire cs_n;

    // SPI Master
    spi_master #(
        .CLK_DIV(4)
    ) master_inst (
        .clk(clk),
        .rst(rst),
        .start(start),
        .tx_data(master_tx_data),
        .miso(miso),
        .sclk(sclk),
        .mosi(mosi),
        .cs_n(cs_n),
        .rx_data(master_rx_data),
        .done(master_done)
    );

    // SPI Slave
    spi_slave slave_inst (
        .clk(clk),
        .rst(rst),
        .sclk(sclk),
        .mosi(mosi),
        .cs_n(cs_n),
        .tx_data(slave_tx_data),
        .miso(miso),
        .rx_data(slave_rx_data),
        .valid(slave_valid)
    );

endmodule