library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity tb_monocylindre is
end entity;

architecture sim of tb_monocylindre is
    constant CLK_PERIOD : time := 10 ns;
    constant CPS_PERIOD : time := 100 ns;   -- période de cps (12 impulsions par tour ? 1 tour = 1.2 us)
    
    signal clk           : std_logic := '0';
    signal reset         : std_logic := '0';
    signal cps           : std_logic := '0';
    signal spark_advance : std_logic := '0';
    signal spark_retard  : std_logic := '0';
    signal vi, vo, sp, fi : std_logic;
    
begin
    -- Horloge
    clk <= not clk after CLK_PERIOD/2;
    
    -- Génération de cps en continu (boucle infinie)
    process
    begin
        wait for 50 ns;   -- délai initial après reset
        loop
            cps <= '1';
            wait for 20 ns;
            cps <= '0';
            wait for CPS_PERIOD - 20 ns;
        end loop;
    end process;
    
    -- Instanciation du modèle
    uut: entity work.monocylindre_top
        generic map (SPARK_BASE => 17)
        port map (
            clk           => clk,
            reset         => reset,
            cps           => cps,
            spark_advance => spark_advance,
            spark_retard  => spark_retard,
            vi            => vi,
            vo            => vo,
            sp            => sp,
            fi            => fi
        );
    
    -- Séquence de test
    process
    begin
        -- Reset initial
        reset <= '1';
        wait for 100 ns;
        reset <= '0';
        wait for 2 us;
        
        -- Activer l'avance pendant 2 us
        spark_advance <= '1';
        wait for 2 us;
        spark_advance <= '0';
        
        -- Activer le retard pendant 2 us
        spark_retard <= '1';
        wait for 2 us;
        spark_retard <= '0';
        
        -- Laisser tourner encore un peu
        wait for 2 us;
        
        -- Fin de simulation (optionnel : on peut laisser tourner indéfiniment)
        wait;
    end process;
end architecture;
