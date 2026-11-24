
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_unpack is
end tb_fp_unpack;

architecture Behavioral of tb_fp_unpack is

    signal x       : std_logic_vector(31 downto 0);
    signal sign    : std_logic;
    signal exp     : std_logic_vector(7 downto 0);
    signal mantisa : std_logic_vector(23 downto 0);
    signal is_zero : std_logic;
    signal is_inf  : std_logic;
    signal is_nan  : std_logic;

begin

    uut: entity work.fp_unpack
        port map (
            x => x,
            sign => sign,
            exp => exp,
            mantisa => mantisa,
            is_zero => is_zero,
            is_inf => is_inf,
            is_nan => is_nan
        );

    process
    begin

        -- Test 1: 1.0
        x <= x"3F800000";
        wait for 10 ns;

        assert sign = '0' and exp = x"7F"
               and mantisa = x"800000"
               and is_zero = '0'
               and is_inf = '0'
               and is_nan = '0'
        report "Eroare la 1.0"
        severity error;

        -- Test 2: -2.5
        x <= x"C0200000";
        wait for 10 ns;

        assert sign = '1' and exp = x"80"
               and mantisa = x"A00000"
        report "Eroare la -2.5"
        severity error;

        -- Test 3: zero
        x <= x"00000000";
        wait for 10 ns;

        assert is_zero = '1'
               and mantisa = x"000000"
        report "Eroare la zero"
        severity error;

        -- Test 4: subnormal
        x <= x"00000001";
        wait for 10 ns;

        assert is_zero = '1'
               and mantisa = x"000000"
        report "Eroare la subnormal"
        severity error;

        -- Test 5: infinit pozitiv
        x <= x"7F800000";
        wait for 10 ns;

        assert is_inf = '1'
        report "Eroare la infinit"
        severity error;

        -- Test 6: NaN
        x <= x"7FC00000";
        wait for 10 ns;

        assert is_nan = '1'
        report "Eroare la NaN"
        severity error;

        report "Toate testele fp_unpack au trecut!"
        severity note;

        wait;
    end process;

end Behavioral;
