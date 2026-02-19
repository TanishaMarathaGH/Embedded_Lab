library ieee;
use ieee.std_logic_1164.all;

entity tb_mul2x2 is
end tb_mul2x2;

architecture tb of tb_mul2x2 is

    component mul_2x2
        port(
            A : in  std_logic_vector(1 downto 0);
            B : in  std_logic_vector(1 downto 0);
            product : out std_logic_vector(3 downto 0)
        );
    end component;

    signal A, B : std_logic_vector(1 downto 0) := "00";
    signal product : std_logic_vector(3 downto 0);
begin

    uut : mul_2x2
        port map(
            A => A,
            B => B,
            product => product
        );
    process
    begin
        A <= "00"; B <= "00"; wait for 10 ns;
        A <= "01"; B <= "10"; wait for 10 ns;
        A <= "10"; B <= "11"; wait for 10 ns;
        A <= "11"; B <= "11"; wait for 10 ns;
        wait;
    end process;

end tb;
