library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity mul_2x2 is
    port(
        A, B    : in  std_logic_vector(1 downto 0);
        product : out std_logic_vector(3 downto 0)
    );
end mul_2x2;

architecture behaviour of mul_2x2 is
begin
    product <= std_logic_vector(unsigned(A) * unsigned(B));
end behaviour;

