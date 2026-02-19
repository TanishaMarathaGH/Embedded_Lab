library IEEE;
use IEEE.std_logic_1164.all;

entity tb_comparator2bit is
end tb_comparator2bit;

architecture sum of tb_comparator2bit is
    component comparator2bit is
        port(
            A1, A0, B1, B0 : in  STD_LOGIC;
            A_gt_B, A_eq_B, A_lt_B : out STD_LOGIC
        );
    end component;

    signal A1, A0 : std_logic := '0';
    signal B1, B0 : std_logic := '0';
    signal A_gt_B, A_eq_B, A_lt_B : std_logic;
begin
    UUT : comparator2bit
        port map(
            A1 => A1,
            A0 => A0,
            B1 => B1,
            B0 => B0,
            A_gt_B => A_gt_B,
            A_eq_B => A_eq_B,
            A_lt_B => A_lt_B
        );

    stim_proc: process
    begin
        A1 <= '0'; A0 <= '0'; B1 <= '0'; B0 <= '0'; wait for 10 ns;
        A1 <= '0'; A0 <= '1'; B1 <= '0'; B0 <= '0'; wait for 10 ns;
        A1 <= '0'; A0 <= '0'; B1 <= '0'; B0 <= '1'; wait for 10 ns;
        A1 <= '0'; A0 <= '1'; B1 <= '0'; B0 <= '1'; wait for 10 ns;
        A1 <= '1'; A0 <= '0'; B1 <= '0'; B0 <= '0'; wait for 10 ns;
        A1 <= '1'; A0 <= '1'; B1 <= '0'; B0 <= '0'; wait for 10 ns;
        A1 <= '1'; A0 <= '0'; B1 <= '0'; B0 <= '1'; wait for 10 ns;
        A1 <= '1'; A0 <= '1'; B1 <= '0'; B0 <= '1'; wait for 10 ns;
        wait;
    end process;
end sum;
