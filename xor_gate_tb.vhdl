library ieee;
use ieee.std_logic_1164.all;

entity xor_bench is 
end xor_bench;

architecture tb of xor_bench is
    component xor_gate
        Port (
            a,b : in std_logic;
            q : out std_logic
        );
    end component;
        signal a_in, b_in, q_out : std_ulogic;
        begin
            UUT : xor_gate
                port map(a=>a_in,b=>b_in,q=>q_out);
            process
                begin
                    a_in <= '0'; b_in <= '0'; 
						wait for 100 ns;
                    a_in <= '0'; b_in <= '1'; 
						wait for 100 ns;
                    a_in <= '1'; b_in <= '0'; 
						wait for 100 ns;
                    a_in <= '1'; b_in <= '1'; 
						wait for 100 ns; 
					wait;
                end process;
        end tb;
