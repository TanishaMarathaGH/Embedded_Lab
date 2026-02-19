LIBRARY ieee;
USE ieee.std_logic_1164.ALL;

ENTITY tb_decoder2to4 IS
END tb_decoder2to4;

ARCHITECTURE sum of tb_decoder2to4 IS
    COMPONENT decoder2to4
        PORT(
            a  : IN std_logic_vector(1 downto 0);
            en : IN std_logic;
            y  : OUT std_logic_vector(3 downto 0)
        );
    END COMPONENT;

    signal a  : std_logic_vector(1 downto 0) := (others => '0');
    signal en : std_logic := '0';
    signal y  : std_logic_vector(3 downto 0);

begin
    UUT : decoder2to4
        PORT MAP (a => a, en => en, y => y);

    stim_proc: process
    begin
        en <= '1'; wait for 10 ns;
        a <= "00"; wait for 10 ns;
        a <= "01"; wait for 10 ns;
        a <= "10"; wait for 10 ns;
        a <= "11"; wait for 10 ns;
        en <= '0'; wait for 10 ns;
        wait;
    end process;
end sum;
