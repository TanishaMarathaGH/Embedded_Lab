library ieee;
use ieee.std_logic_1164.all;
-------------------------------------------------
-- OR Gate Design
-------------------------------------------------
entity or_gate is
    port (
        a : in  std_logic;
        b : in  std_logic;
        q : out std_logic
    );
end or_gate;

architecture behavioral of or_gate is
begin
    q <= a or b;  --signal assignment
    -- Output q is assigned the logical OR of inputs a and b [ q = a OR b ]
end behavioral;

-------------------------------------------------
-- Testbench (library/use REQUIRED again)
-------------------------------------------------
library ieee;
use ieee.std_logic_1164.all;

entity or_bench is
end or_bench;

architecture tb of or_bench is

    component or_gate
        port (
            a : in  std_logic;
            b : in  std_logic;
            q : out std_logic
        );
    end component;

    signal a_in  : std_logic;
    signal b_in  : std_logic;
    signal q_out : std_logic;

begin
    -- a_in, b_in ? test inputs
    --q_out ? observed output

    uut : or_gate
        port map (
            a => a_in,
            b => b_in,
            q => q_out
        );

    process
    begin
        a_in <= '0'; 
	b_in <= '0';
        wait for 100 ns;

        a_in <= '0'; 
	b_in <= '1';
        wait for 100 ns;

        a_in <= '1'; 
	b_in <= '0';
        wait for 100 ns;

        a_in <= '1'; 
	b_in <= '1';
        wait for 100 ns;

        wait;
    end process;

end tb;

