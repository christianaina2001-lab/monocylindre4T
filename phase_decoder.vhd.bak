library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity phase_decoder is
    port (
        position : in  integer range 0 to 23;
        phase    : out std_logic_vector(1 downto 0)
    );
end entity;

architecture rtl of phase_decoder is
begin
    process(position)
    begin
        if position < 6 then
            phase <= "00";   -- admission
        elsif position < 12 then
            phase <= "01";   -- compression
        elsif position < 18 then
            phase <= "10";   -- combustion
        else
            phase <= "11";   -- échappement
        end if;
    end process;
end architecture;
