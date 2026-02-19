library ieee;
use ieee.std_logic_1164.all;

entity or_gate is
	port (
		a,b: in std_logic;
		q: out std_logic);
end or_gate;

architecture behavioral of or_gate is
	begin 
		q <= a OR b;
end behavioral;
