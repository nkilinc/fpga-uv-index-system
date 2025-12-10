-- ================================================================
--  TOP MODULE
--  Bu modül, uv_index_calc ve uv_classifier modüllerini bağlar.
--  Giriş: adc_in (12-bit)
--  Çıkış: LED sinyalleri
-- ================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity top_module is
    Port(
        adc_in     : in  unsigned(11 downto 0); -- ADC değeri
        led_green  : out std_logic;
        led_yellow : out std_logic;
        led_orange : out std_logic;
        led_red    : out std_logic
    );
end top_module;

architecture Structural of top_module is

    -- Alt modüller arasında UV index taşıyan sinyal
    signal uv_idx : unsigned(4 downto 0);

begin

    -- ADC → UV Index
    calc_inst : entity work.uv_index_calc
        port map(
            uv_voltage => adc_in,
            uv_index   => uv_idx
        );

    -- UV index → LED kontrolü
    class_inst : entity work.uv_classifier
        port map(
            uv_index   => uv_idx,
            led_green  => led_green,
            led_yellow => led_yellow,
            led_orange => led_orange,
            led_red    => led_red
        );

end Structural;
