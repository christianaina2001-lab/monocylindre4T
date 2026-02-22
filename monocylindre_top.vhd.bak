library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity monocylindre_top is
    generic (
        SPARK_BASE : integer := 17
    );
    port (
        clk           : in  std_logic;
        reset         : in  std_logic;
        cps           : in  std_logic;
        spark_advance : in  std_logic;
        spark_retard  : in  std_logic;
        vi            : out std_logic;
        vo            : out std_logic;
        sp            : out std_logic;
        fi            : out std_logic
    );
end entity;

architecture structural of monocylindre_top is
    signal position : integer range 0 to 23;
    signal phase    : std_logic_vector(1 downto 0);
begin
    u_counter: entity work.counter_cps
        port map (
            clk      => clk,
            reset    => reset,
            cps      => cps,
            position => position
        );

    u_phase: entity work.phase_decoder
        port map (
            position => position,
            phase    => phase
        );

    u_output: entity work.output_control
        generic map (
            SPARK_BASE => SPARK_BASE
        )
        port map (
            clk           => clk,
            reset         => reset,
            phase         => phase,
            position      => position,
            spark_advance => spark_advance,
            spark_retard  => spark_retard,
            vi            => vi,
            vo            => vo,
            sp            => sp,
            fi            => fi
        );
end architecture;
