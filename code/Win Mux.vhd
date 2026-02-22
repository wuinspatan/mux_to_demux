library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux16_1 is
    Port (
        D  : in  STD_LOGIC_VECTOR (15 downto 0); -- D15 - D0
        S  : in  STD_LOGIC_VECTOR (3 downto 0);  -- S3 S2 S1 S0
        Y  : out STD_LOGIC
    );
end mux16_1;

architecture Structural of mux16_1 is

    signal and_out : STD_LOGIC_VECTOR(15 downto 0);
    signal or1, or2, or3, or4 : STD_LOGIC;

begin

    -- AND gate 5-input 
    and_out(0)  <= D(0)  and not S(3) and not S(2) and not S(1) and not S(0);
    and_out(1)  <= D(1)  and not S(3) and not S(2) and not S(1) and     S(0);
    and_out(2)  <= D(2)  and not S(3) and not S(2) and     S(1) and not S(0);
    and_out(3)  <= D(3)  and not S(3) and not S(2) and     S(1) and     S(0);

    and_out(4)  <= D(4)  and not S(3) and     S(2) and not S(1) and not S(0);
    and_out(5)  <= D(5)  and not S(3) and     S(2) and not S(1) and     S(0);
    and_out(6)  <= D(6)  and not S(3) and     S(2) and     S(1) and not S(0);
    and_out(7)  <= D(7)  and not S(3) and     S(2) and     S(1) and     S(0);

    and_out(8)  <= D(8)  and     S(3) and not S(2) and not S(1) and not S(0);
    and_out(9)  <= D(9)  and     S(3) and not S(2) and not S(1) and     S(0);
    and_out(10) <= D(10) and     S(3) and not S(2) and     S(1) and not S(0);
    and_out(11) <= D(11) and     S(3) and not S(2) and     S(1) and     S(0);

    and_out(12) <= D(12) and     S(3) and     S(2) and not S(1) and not S(0);
    and_out(13) <= D(13) and     S(3) and     S(2) and not S(1) and     S(0);
    and_out(14) <= D(14) and     S(3) and     S(2) and     S(1) and not S(0);
    and_out(15) <= D(15) and     S(3) and     S(2) and     S(1) and     S(0);

    -- OR gate 4-input 
    or1 <= and_out(0)  or and_out(1)  or and_out(2)  or and_out(3);
    or2 <= and_out(4)  or and_out(5)  or and_out(6)  or and_out(7);
    or3 <= and_out(8)  or and_out(9)  or and_out(10) or and_out(11);
    or4 <= and_out(12) or and_out(13) or and_out(14) or and_out(15);

    -- OR gate Output Y 4-input
    Y <= or1 or or2 or or3 or or4;

end Structural;

