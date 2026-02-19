
library IEEE;
use IEEE.std_logic_1164.all;

entity adder_bench is
--empty
end adder_bench;

architecture tb of adder_bench is 
    component full_adder is
        port(
            A,B,C_in : in STD_LOGIC;
            S,Cout : out STD_LOGIC
        );
    end component;
 
    signal a_in : std_logic := '0';
    signal b_in : std_logic := '0';
    signal c_in : std_logic := '0';
    signal q_out : std_ulogic;
    signal c_out : std_ulogic;

    begin 
        UUT : full_adder 
            port map(
                    A => a_in, 
                    B => b_in, 
                    C_in => c_in, 
                    S => q_out, 
                    Cout => c_out
                );
        process begin
            a_in <= '0';b_in <= '0';c_in <= '0';wait for 10 ns;
            a_in <= '0';b_in <= '0';c_in <= '1';wait for 10 ns;
            a_in <= '0';b_in <= '1';c_in <= '0';wait for 10 ns;
            a_in <= '0';b_in <= '1';c_in <= '1';wait for 10 ns;
            a_in <= '1';b_in <= '0';c_in <= '0';wait for 10 ns;
            a_in <= '1';b_in <= '0';c_in <= '1';wait for 10 ns;
            a_in <= '1';b_in <= '1';c_in <= '0';wait for 10 ns;
            a_in <= '1';b_in <= '1';c_in <= '1';wait;
        end process;
    end tb;
