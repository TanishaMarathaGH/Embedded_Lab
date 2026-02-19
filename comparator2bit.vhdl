library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity comparator2bit is
    Port (
        A1, A0 : in std_logic;
        B1, B0 : in std_logic;
        A_gt_B : out std_logic;
        A_eq_B : out std_logic;
        A_lt_B : out std_logic
    );
end comparator2bit;

architecture behaviour of comparator2bit is
begin
    -- A equals B when both bits match
    A_eq_B <= (A1 xnor B1) and (A0 xnor B0);

    -- A greater than B logic
    A_gt_B <= (A1 and (not B1)) or
              ((A1 xnor B1) and (A0 and (not B0)));

    -- A less than B logic
    A_lt_B <= ((not A1) and B1) or
              ((A1 xnor B1) and ((not A0) and B0));

end behaviour;

