library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_4to1 is
    Port (
        d0, d1, d2, d3 : in  STD_LOGIC;
        s1, s0         : in  STD_LOGIC;
        y              : out STD_LOGIC
    );
end mux_4to1;

architecture dataflow of mux_4to1 is
begin
    y <= d0 when (s1 = '0' and s0 = '0') else
         d1 when (s1 = '0' and s0 = '1') else
         d2 when (s1 = '1' and s0 = '0') else
         d3;
end dataflow;


