-- ================================================================
--  UV INDEX CALCULATOR (LUT VERSION)
--  ADC (0–4095) → UV Index (0–11)
--  LUT = Look-Up Table: Bölme işlemi yok, direkt tablo okuma
-- ================================================================

library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity uv_index_calc is
    Port (
        uv_voltage : in  unsigned(11 downto 0);   -- ADC değeri (12-bit)
        uv_index   : out unsigned(4 downto 0)     -- UV index (0–11)
    );
end uv_index_calc;

architecture Behavioral of uv_index_calc is

    -- LUT: 4096 elemanlı bir UV index tablosu
    type lut_array is array (0 to 4095) of unsigned(4 downto 0);

    -- Her aralık UV indeksine dönüştürülür
    signal uv_lut : lut_array := (

        -- LOW (0–2)
        0 to 372      => to_unsigned(0,5),
        373 to 745    => to_unsigned(1,5),
        746 to 1118   => to_unsigned(2,5),

        -- MODERATE (3–5)
        1119 to 1491  => to_unsigned(3,5),
        1492 to 1864  => to_unsigned(4,5),
        1865 to 2237  => to_unsigned(5,5),

        -- HIGH (6–7)  → TURUNCU LED
        2238 to 2609  => to_unsigned(6,5),
        2610 to 2982  => to_unsigned(7,5),

        -- VERY HIGH (8–10)
        2983 to 3355  => to_unsigned(8,5),
        3356 to 3728  => to_unsigned(9,5),
        3729 to 4095  => to_unsigned(10,5)

        -- Not: UV 11 istenirse eklenebilir, ama 4095 sınır olduğu için gerek yok.
    );

begin

    -- ADC değeri direkt LUT tablosunun adresi gibi çalışır
    process(uv_voltage)
    begin
        uv_index <= uv_lut(to_integer(uv_voltage));
    end process;

end Behavioral;
