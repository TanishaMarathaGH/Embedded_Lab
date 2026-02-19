library ieee;
use ieee.std_logic_1164.all;    

entity andgate is 
	port(
		a,b : in std_logic;
		c : out std_logic);
end andgate;

architecture behavioral of andgate is
	begin 
		c <= a and b;
end behavioral;

---architecture at1 of andgate is
---	begin
---	process(a,b) is 
---		begin 
---			c <= a and b;
---		end process;
---	end at1;