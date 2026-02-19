library ieee;
use ieee.std_logic_1164.all;

entity not2 is 
end not2;

architecture tb of not2 is
    component invertor_gate
        Port (
            a : in std_logic;
            q : out std_logic
        );
    end component;
        signal a_in, q_out : std_logic;
        begin
            UUT : invertor_gate
                port map(a => a_in, q => q_out );
            process
                begin
                    a_in <= '0';
						wait for 100 ns;
                    a_in <= '1'; 
						wait for 100 ns;
					a_in <= '0'; 
					wait;
                end process;
        end tb;