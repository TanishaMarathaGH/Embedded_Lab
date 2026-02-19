library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_alu is
end tb_alu;

architecture behaviour of tb_alu is

    component alu
        port(
            A, B   : in  signed(3 downto 0);
            SEL    : in  std_logic_vector(2 downto 0);
            RESULT : out signed(3 downto 0)
        );
    end component;

    signal A      : signed(3 downto 0) := (others => '0');
    signal B      : signed(3 downto 0) := (others => '0');
    signal sel    : std_logic_vector(2 downto 0) := "000";
    signal result : signed(3 downto 0);

begin
    uut: alu
        port map (
            A      => A,
            B      => B,
            SEL    => sel,
            RESULT => result
        );

    stim_proc: process
    begin
        A <= "0011"; B <= "0101"; sel <= "000"; wait for 10 ns;
        A <= "0101"; B <= "0001"; sel <= "001"; wait for 10 ns;
        A <= "1100"; B <= "1010"; sel <= "010"; wait for 10 ns;
        A <= "1100"; B <= "0011"; sel <= "011"; wait for 10 ns;
        wait;
    end process;

end behaviour;

