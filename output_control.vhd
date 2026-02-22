library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity output_control is
    generic (
        SPARK_BASE : integer := 17
    );
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        phase         : in  std_logic_vector(1 downto 0);
        position      : in  integer range 0 to 23;
        spark_advance : in  std_logic;
        spark_retard  : in  std_logic;
        vi            : out std_logic;
        vo            : out std_logic;
        sp            : out std_logic;
        fi            : out std_logic
    );
end entity;

architecture rtl of output_control is
    signal spark_pos : integer range 0 to 23;
begin
    -- Calcul de la position d'allumage avec avance/retard (combinatoire)
    process(spark_advance, spark_retard)
        variable tmp : integer;
    begin
        tmp := SPARK_BASE;
        if spark_advance = '1' then
            tmp := tmp - 1;
        elsif spark_retard = '1' then
            tmp := tmp + 1;
        end if;
        -- Gestion modulo 24
        if tmp < 0 then
            tmp := 23;
        elsif tmp > 23 then
            tmp := 0;
        end if;
        spark_pos <= tmp;
    end process;

    -- Génération synchrone des sorties
    process(clk, reset)
    begin
        if reset = '1' then
            vi <= '0';
            vo <= '0';
            sp <= '0';
            fi <= '0';
        elsif rising_edge(clk) then
            -- Par défaut, tout à 0
            vi <= '0';
            vo <= '0';
            sp <= '0';
            fi <= '0';
            
            case phase is
                when "00" =>   -- admission
                    vi <= '1';
                    fi <= '1';
                when "01" =>   -- compression
                    -- rien
                when "10" =>   -- combustion
                    if position = spark_pos then
                        sp <= '1';
                    end if;
                when "11" =>   -- échappement
                    vo <= '1';
                when others =>
                    null;
            end case;
        end if;
    end process;
end architecture;
