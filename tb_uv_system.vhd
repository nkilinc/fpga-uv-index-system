-- ================================================================
--  TESTBENCH
--  Gerçek sensör yerine ADC değerlerini biz veriyoruz.
--  LED değişimlerini dalga formunda doğruluyoruz.
-- ================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_uv_system is
end tb_uv_system;

architecture behavior of tb_uv_system is

    signal adc_in     : unsigned(11 downto 0);
    signal led_green  : std_logic;
    signal led_yellow : std_logic;
    signal led_orange : std_logic;
    signal led_red    : std_logic;

begin

    -- Test Edilen Ünite (UUT)
    uut: entity work.top_module
        port map(
            adc_in     => adc_in,
            led_green  => led_green,
            led_yellow => led_yellow,
            led_orange => led_orange,
            led_red    => led_red
        );

    -- Test Sinyalleri
    stim_proc: process
    begin
        adc_in <= to_unsigned(0, 12);      wait for 50 ns;  -- Green
        adc_in <= to_unsigned(800, 12);    wait for 50 ns;  -- Green
        adc_in <= to_unsigned(4095, 12);   wait for 50 ns;  -- Red
        adc_in <= to_unsigned(2300, 12);   wait for 50 ns;  -- Orange
        adc_in <= to_unsigned(1500, 12);   wait for 50 ns;  -- Yellow
        adc_in <= to_unsigned(200, 12);    wait for 50 ns;  -- Green
        wait;
    end process;

end behavior;
