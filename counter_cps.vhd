library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity counter_cps is
    port (
        clk      : in  std_logic;
        reset    : in  std_logic;
        cps      : in  std_logic;
        position : out integer range 0 to 23
    );
end entity;

architecture rtl of counter_cps is
    signal count : integer range 0 to 23 := 0;
begin
    process(clk, reset)
    begin
        if reset = '1' then
            count <= 0;
        elsif rising_edge(clk) then
            if cps = '1' then
                if count = 23 then
                    count <= 0;
                else
                    count <= count + 1;
                end if;
            end if;
        end if;
    end process;
    position <= count;
end architecture;
