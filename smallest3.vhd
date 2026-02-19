library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity smallest3 is
    port(
        A, B, C : in  unsigned(3 downto 0);
        MIN     : out unsigned(3 downto 0)
    );
end smallest3;

architecture Behavioral of smallest3 is
begin
    process(A, B, C)
    begin
        if (A <= B) and (A <= C) then
            MIN <= A;
        elsif (B <= A) and (B <= C) then
            MIN <= B;
        else
            MIN <= C;
        end if;
    end process;
end Behavioral;

