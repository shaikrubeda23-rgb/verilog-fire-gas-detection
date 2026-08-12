`timescale 1ns/1ps

module fire_gas_detector_tb;

    reg fire_sensor;
    reg gas_sensor;

    wire alarm;
    wire warning_led;

    fire_gas_detector uut (
        .fire_sensor(fire_sensor),
        .gas_sensor(gas_sensor),
        .alarm(alarm),
        .warning_led(warning_led)
    );

    initial begin

        // Normal condition
        fire_sensor = 0;
        gas_sensor = 0;
        #10;

        // Fire detected
        fire_sensor = 1;
        gas_sensor = 0;
        #10;

        // Gas detected
        fire_sensor = 0;
        gas_sensor = 1;
        #10;

        // Both detected
        fire_sensor = 1;
        gas_sensor = 1;
        #10;

        // Back to normal
        fire_sensor = 0;
        gas_sensor = 0;
        #10;

        $finish;
    end

    initial begin
        $monitor("Time=%0t | Fire=%b | Gas=%b | Alarm=%b | LED=%b",
                 $time, fire_sensor, gas_sensor, alarm, warning_led);
    end

endmodule