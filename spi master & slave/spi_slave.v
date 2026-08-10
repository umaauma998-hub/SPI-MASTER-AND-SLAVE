//==========================================================
// SPI Slave
// 8-bit SPI communication
//==========================================================

module spi_slave(

    input  wire       clk,
    input  wire       rst,

    input  wire       sclk,
    input  wire       cs,
    input  wire       mosi,

    output reg        miso,

    input  wire [7:0] tx_data,
    output reg [7:0] rx_data,

    output reg        done

);

reg [7:0] rx_shift;
reg [7:0] tx_shift;

reg [3:0] bit_count;

reg sclk_prev;

always @(posedge clk or posedge rst) begin

    if (rst) begin

        rx_shift  <= 0;
        tx_shift  <= 0;

        rx_data   <= 0;

        miso      <= 0;

        bit_count <= 0;

        done      <= 0;

        sclk_prev <= 0;

    end

    else begin

        done <= 0;

        sclk_prev <= sclk;

        if (cs) begin

            bit_count <= 0;
            miso <= 0;

            tx_shift <= tx_data;

        end

        else begin

            // Rising edge: sample MOSI
            if (!sclk_prev && sclk) begin

                rx_shift <= {rx_shift[6:0], mosi};

            end

            // Falling edge: update MISO
            if (sclk_prev && !sclk) begin

                if (bit_count == 7) begin

                    rx_data <= rx_shift;
                    done <= 1'b1;

                end

                else begin

                    bit_count <= bit_count + 1'b1;

                    tx_shift <= {tx_shift[6:0], 1'b0};

                    miso <= tx_shift[6];

                end

            end

        end

    end

end

endmodule