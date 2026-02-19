library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_smallest3 is
end tb_smallest3;

architecture test of tb_smallest3 is

    signal A, B, C : unsigned(3 downto 0);
    signal MIN     : unsigned(3 downto 0);

begin

    uut: entity work.smallest3
        port map(
            A => A,
            B => B,
            C => C,
            MIN => MIN
        );

    process
    begin
       -- Test Case 1
        A <= "0011";  -- 3
        B <= "0101";  -- 5
        C <= "0001";  -- 1
        wait for 10 ns;

        -- Test Case 2
        A <= "0110";  -- 6
        B <= "0010";  -- 2
        C <= "0100";  -- 4
        wait for 10 ns;

        -- Test Case 3
        A <= "0000";  -- 0
        B <= "0111";  -- 7
        C <= "1010";  -- 5
        wait for 10 ns;

        -- Test Case 4
        A <= "1001";  -- 9
        B <= "1011";  -- 1
        C <= "1010";  -- 10
        wait for 10 ns;

        -- Test Case 5
        A <= "1110";  -- 14
        B <= "1011";  -- 11
        C <= "0010";  -- 2
        wait for 10 ns;
        
        wait;
    end process;

end test;
