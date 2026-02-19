library ieee;
use ieee.std_logic_1164.all;

entity tb_and is
end tb_and;

architecture behavioural of tb_and is
    signal a, b : std_logic := '0';
    signal y    : std_logic;
begin

    y <= a and b;

    process
    begin
        a <= '0'; b <= '0';
        wait for 10 ns;
        assert (y = '0') report "FAIL: 0 AND 0" severity error;

        a <= '0'; b <= '1';
        wait for 10 ns;
        assert (y = '0') report "FAIL: 0 AND 1" severity error;

        a <= '1'; b <= '0';
        wait for 10 ns;
        assert (y = '0') report "FAIL: 1 AND 0" severity error;

        a <= '1'; b <= '1';
        wait for 10 ns;
        assert (y = '1') report "FAIL: 1 AND 1" severity error;

        wait;
    end process;

end behavioural;