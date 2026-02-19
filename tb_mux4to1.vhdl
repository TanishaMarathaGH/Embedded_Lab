library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_mux4to1 is
end tb_mux4to1;

architecture sum of tb_mux4to1 is
    component mux_4to1
        Port (
            d0, d1, d2, d3 : in  STD_LOGIC;
            s1, s0         : in  STD_LOGIC;
            y              : out STD_LOGIC
        );
    end component;

    signal d0, d1, d2, d3 : STD_LOGIC := '0';
    signal s1, s0         : STD_LOGIC := '0';
    signal y              : STD_LOGIC;
begin
    uut: mux_4to1
        port map(
            d0 => d0,
            d1 => d1,
            d2 => d2,
            d3 => d3,
            s1 => s1,
            s0 => s0,
            y  => y
        );

    stim_proc: process
    begin
        d0 <= '0';
        d1 <= '1';
        d2 <= '0';
        d3 <= '1';

        s1 <= '0'; s0 <= '0'; wait for 10 ns;
        s1 <= '0'; s0 <= '1'; wait for 10 ns;
        s1 <= '1'; s0 <= '0'; wait for 10 ns;
        s1 <= '1'; s0 <= '1'; wait for 10 ns;

        wait;
    end process;

end sum;

