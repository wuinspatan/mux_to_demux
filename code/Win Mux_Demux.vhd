library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity mux_demux_16 is
    Port (
        Din      : in  STD_LOGIC_VECTOR(15 downto 0); -- Input data
        S_mux    : in  STD_LOGIC_VECTOR(3 downto 0);  -- Selector MUX
        S_demux  : in  STD_LOGIC_VECTOR(3 downto 0);  -- Selector DEMUX
        Dout     : out STD_LOGIC_VECTOR(15 downto 0)  -- Output data
    );
end mux_demux_16;

architecture Structural of mux_demux_16 is

    signal and_out : STD_LOGIC_VECTOR(15 downto 0);
    signal or1, or2, or3, or4 : STD_LOGIC;
    signal Y : STD_LOGIC;

begin
    ----------------------------------------------------------------
    -- MUX 16:1
    ----------------------------------------------------------------
    and_out(0)  <= Din(0)  and not S_mux(3) and not S_mux(2) and not S_mux(1) and not S_mux(0);
    and_out(1)  <= Din(1)  and not S_mux(3) and not S_mux(2) and not S_mux(1) and     S_mux(0);
    and_out(2)  <= Din(2)  and not S_mux(3) and not S_mux(2) and     S_mux(1) and not S_mux(0);
    and_out(3)  <= Din(3)  and not S_mux(3) and not S_mux(2) and     S_mux(1) and     S_mux(0);

    and_out(4)  <= Din(4)  and not S_mux(3) and     S_mux(2) and not S_mux(1) and not S_mux(0);
    and_out(5)  <= Din(5)  and not S_mux(3) and     S_mux(2) and not S_mux(1) and     S_mux(0);
    and_out(6)  <= Din(6)  and not S_mux(3) and     S_mux(2) and     S_mux(1) and not S_mux(0);
    and_out(7)  <= Din(7)  and not S_mux(3) and     S_mux(2) and     S_mux(1) and     S_mux(0);

    and_out(8)  <= Din(8)  and     S_mux(3) and not S_mux(2) and not S_mux(1) and not S_mux(0);
    and_out(9)  <= Din(9)  and     S_mux(3) and not S_mux(2) and not S_mux(1) and     S_mux(0);
    and_out(10) <= Din(10) and     S_mux(3) and not S_mux(2) and     S_mux(1) and not S_mux(0);
    and_out(11) <= Din(11) and     S_mux(3) and not S_mux(2) and     S_mux(1) and     S_mux(0);

    and_out(12) <= Din(12) and     S_mux(3) and     S_mux(2) and not S_mux(1) and not S_mux(0);
    and_out(13) <= Din(13) and     S_mux(3) and     S_mux(2) and not S_mux(1) and     S_mux(0);
    and_out(14) <= Din(14) and     S_mux(3) and     S_mux(2) and     S_mux(1) and not S_mux(0);
    and_out(15) <= Din(15) and     S_mux(3) and     S_mux(2) and     S_mux(1) and     S_mux(0);

    or1 <= and_out(0)  or and_out(1)  or and_out(2)  or and_out(3);
    or2 <= and_out(4)  or and_out(5)  or and_out(6)  or and_out(7);
    or3 <= and_out(8)  or and_out(9)  or and_out(10) or and_out(11);
    or4 <= and_out(12) or and_out(13) or and_out(14) or and_out(15);

    Y <= or1 or or2 or or3 or or4;

    ----------------------------------------------------------------
    -- DEMUX 1:16
    ----------------------------------------------------------------
    Dout(0)  <= Y and not S_demux(3) and not S_demux(2) and not S_demux(1) and not S_demux(0);
    Dout(1)  <= Y and not S_demux(3) and not S_demux(2) and not S_demux(1) and     S_demux(0);
    Dout(2)  <= Y and not S_demux(3) and not S_demux(2) and     S_demux(1) and not S_demux(0);
    Dout(3)  <= Y and not S_demux(3) and not S_demux(2) and     S_demux(1) and     S_demux(0);

    Dout(4)  <= Y and not S_demux(3) and     S_demux(2) and not S_demux(1) and not S_demux(0);
    Dout(5)  <= Y and not S_demux(3) and     S_demux(2) and not S_demux(1) and     S_demux(0);
    Dout(6)  <= Y and not S_demux(3) and     S_demux(2) and     S_demux(1) and not S_demux(0);
    Dout(7)  <= Y and not S_demux(3) and     S_demux(2) and     S_demux(1) and     S_demux(0);

    Dout(8)  <= Y and     S_demux(3) and not S_demux(2) and not S_demux(1) and not S_demux(0);
    Dout(9)  <= Y and     S_demux(3) and not S_demux(2) and not S_demux(1) and     S_demux(0);
    Dout(10) <= Y and     S_demux(3) and not S_demux(2) and     S_demux(1) and not S_demux(0);
    Dout(11) <= Y and     S_demux(3) and not S_demux(2) and     S_demux(1) and     S_demux(0);

    Dout(12) <= Y and     S_demux(3) and     S_demux(2) and not S_demux(1) and not S_demux(0);
    Dout(13) <= Y and     S_demux(3) and     S_demux(2) and not S_demux(1) and     S_demux(0);
    Dout(14) <= Y and     S_demux(3) and     S_demux(2) and     S_demux(1) and not S_demux(0);
    Dout(15) <= Y and     S_demux(3) and     S_demux(2) and     S_demux(1) and     S_demux(0);

end Structural;

