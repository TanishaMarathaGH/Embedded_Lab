library ieee;
use ieee.std_logic_1164.all;

entity andbench is
end andbench;

architecture tb of andbench is
    component andgate
        Port (
            a : in  std_logic;
            b : in  std_logic;
            c : out std_logic
        );
    end component;

    signal a_in, b_in, c_out : std_logic := '0';
begin
    UUT: andgate port map(
        a => a_in,
        b => b_in,
        c => c_out
    );

    stimulus: process
    begin
        a_in <= '0'; b_in <= '0'; 
		wait for 100 ns;
        a_in <= '0'; b_in <= '1'; 
		wait for 100 ns;
        a_in <= '1'; b_in <= '0'; 
		wait for 100 ns;
        a_in <= '1'; b_in <= '1'; 
		wait for 100 ns; 
			wait; -- stop the process (simulation can be stopped manually)
    end process stimulus;
end tb;

