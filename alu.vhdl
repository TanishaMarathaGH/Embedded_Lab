library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity alu is
    port(
        A, B   : in  signed(3 downto 0);
        SEL    : in  std_logic_vector(2 downto 0);
        RESULT : out signed(3 downto 0)
    );
end alu;

architecture behavioral of alu is
begin
    process(A, B, SEL)
        variable a_u, b_u : unsigned(3 downto 0);
        variable r        : signed(3 downto 0);
    begin
        a_u := unsigned(A);
        b_u := unsigned(B);

        case SEL is
            when "000" =>     -- ADD
                r := signed(a_u + b_u);

            when "001" =>     -- SUB
                r := signed(a_u - b_u);

            when "010" =>     -- AND
                r := A and B;

            when "011" =>     -- OR
                r := A or B;

            when others =>
                r := (others => '0');
        end case;

        RESULT <= r;
    end process;
end behavioral;

