library ieee;
use ieee.std_logic_1164.all;

entity or_bench is 
end or_bench;

architecture tb of or_bench is
    component or_gate
        Port (
            a,b : in std_logic;
            q : out std_logic
        );
    end component;
        signal a_in, b_in, q_out : std_ulogic;
        begin
            UUT : or_gate
                port map(a_in,b_in,q_out);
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