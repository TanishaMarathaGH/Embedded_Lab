library ieee; 
use ieee.std_logic_1164.all; 

entity xnor_bench is 
end xnor_bench; 

architecture tb of xnor_bench is 
	component xnor_gate 
		Port ( 
			a : in std_logic; 
			b : in std_logic; 
			q : out std_logic 
			); 
	end component; 
		signal a_in,b_in,q_out : std_logic; 
		begin 
		UUT: xnor_gate 
			port map (a_in,b_in,q_out); 
		process begin  
		a_in <= '0'; b_in <= '0'; 
			wait for 100 ns; 
		a_in <= '0'; b_in <= '1'; 
			wait for 100 ns; 
		a_in <= '1'; b_in <= '0'; 
			wait for 100 ns; 
		a_in <= '1'; b_in <= '1'; 
			wait for 100 ns; 
	end process; 
end tb;