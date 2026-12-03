module blink_test (
    input wire clk,           // PIN_18 (50MHz)
    input wire reset,         // PIN_61
    output reg [3:0] led1     // PIN_21, PIN_16, PIN_15, PIN_14
);

    reg [25:0] counter;

    always @(posedge clk or negedge reset) begin
        if (!reset) begin
            counter <= 26'd0;
            led1    <= 4'b0000;
        end else begin
            // 25,000,000 نبضة = نصف ثانية تقريباً على ساعة 50MHz
            if (counter >= 26'd24_999_999) begin
                counter <= 26'd0;
                led1    <= ~led1; // عكس حالة الليدات الأربعة معاً
            end else begin
                counter <= counter + 26'd1;
            end
        end
    end

endmodule
