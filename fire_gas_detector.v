module fire_gas_detector (
    input  wire fire_sensor,
    input  wire gas_sensor,
    output reg alarm,
    output reg warning_led
);

    always @(*) begin
        if (fire_sensor || gas_sensor) begin
            alarm = 1'b1;
            warning_led = 1'b1;
        end
        else begin
            alarm = 1'b0;
            warning_led = 1'b0;
        end
    end

endmodule