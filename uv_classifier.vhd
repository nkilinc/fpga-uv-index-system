-- ================================================================
--  UV CLASSIFIER
--  UV Index (0–11) → LED renklerine dönüştürme
--  WHO UV RISK SCALE:
--  0–2: Green, 3–5: Yellow, 6–7: Orange, 8–11: Red
-- ================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uv_classifier is
    Port (
        uv_index   : in  unsigned(4 downto 0);  -- UV index (0–11)
        led_green  : out std_logic;
        led_yellow : out std_logic;
        led_orange : out std_logic;
        led_red    : out std_logic
    );
end uv_classifier;

architecture Behavioral of uv_classifier is
begin
    process(uv_index)
    begin
        -- Tüm LED’ler önce kapalı
        led_green  <= '0';
        led_yellow <= '0';
        led_orange <= '0';
        led_red    <= '0';

        -- Sınıflandırma
        if uv_index <= 2 then
            led_green <= '1';
        elsif uv_index <= 5 then
            led_yellow <= '1';
        elsif uv_index <= 7 then
            led_orange <= '1';
        else
            led_red <= '1';
        end if;
    end process;
end Behavioral;
