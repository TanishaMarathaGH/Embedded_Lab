library ieee;
use ieee.std_logic_1164.all;

entity norbench is
end norbench;

architecture tb of norbench is
    component nor_gate
        Port (
            a : in std_logic;
            b : in std_logic;
            q : out std_logic
        );
    end component;

    signal a_in, b_in, q_out : std_logic;
begin
    UUT: nor_gate
        port map(a => a_in, b => b_in, q => q_out);

    process
    begin
        a_in <= '0'; b_in <= '0';
        wait for 100 ns;
        assert(q_out = '1') report "Fail" severity error;

        a_in <= '0'; b_in <= '1';
        wait for 100 ns;
        assert(q_out = '0') report "Fail" severity error;

        a_in <= '1'; b_in <= '0';
        wait for 100 ns;
        assert(q_out = '0') report "Fail" severity error;

        a_in <= '1'; b_in <= '1';
        wait for 100 ns;
        assert(q_out = '0') report "Fail" severity error;

        wait;
    end process;
end tb;
