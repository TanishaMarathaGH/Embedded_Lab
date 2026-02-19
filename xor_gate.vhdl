library ieee;
use ieee.std_logic_1164.all;

entity xor_gate is
	port (
		a,b: in std_logic;
		q: out std_logic);
end xor_gate;

architecture behavioral of xor_gate is
	begin 
		q <= a XOR b;
end behavioral;