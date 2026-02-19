library IEEE;
use IEEE.std_logic_1164.all;
entity full_adder is 
    port(
            A : in STD_LOGIC;
            B : in STD_LOGIC;
            C_in : in STD_LOGIC;
            S : out STD_LOGIC;
            Cout : out STD_LOGIC 
        );
    end full_adder;

architecture atr1 of full_adder is
    begin
        process(A,B,C_in) is
        begin
            S <= A XOR B XOR C_in ;
            Cout <= (A AND B) OR (C_in AND A) OR (C_in AND B) ;
        end process;
    end atr1;