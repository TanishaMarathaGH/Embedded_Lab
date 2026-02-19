library ieee;
use ieee.std_logic_1164.all;

entity nand_gate is 
	port(
		a : in std_logic;
		b : in std_logic;
		q : out std_logic);
end nand_gate;

architecture art1 of nand_gate is 
	begin 
	process(a,b) is 
		begin 
			q <= a nand b;
		end process;
end art1;