library ieee;
use ieee.std_logic_1164.all;

entity invertor_gate is
	port(
		a : in std_logic;
		q : out std_logic);
end invertor_gate;

architecture art1 of invertor_gate is
	begin process(a) is
		begin
			q <= not(a);
		end process;
	end art1;