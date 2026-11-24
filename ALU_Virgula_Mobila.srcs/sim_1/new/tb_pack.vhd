
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_pack is
end tb_pack;

architecture Behavioral of tb_pack is

    signal x       : std_logic_vector(31 downto 0);
    signal sign    : std_logic := '0';
    signal exp     : std_logic_vector(7 downto 0) := (others => '0');
    signal mantisa : std_logic_vector(22 downto 0) := (others => '0');
    signal is_zero : std_logic := '0';
    signal is_inf  : std_logic := '0';
    signal is_nan  : std_logic := '0';

begin

    uut: entity work.fp_pack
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
        sign <= '0';
        exp <= x"7F";
        mantisa <= "00000000000000000000000";

        wait for 10 ns;

        assert x = x"3F800000"
        report "Eroare la 1.0"
        severity error;


        -- Test 2: -2.5
        sign <= '1';
        exp <= x"80";
        mantisa <= "01000000000000000000000";

        wait for 10 ns;

        assert x = x"C0200000"
        report "Eroare la -2.5"
        severity error;


        -- Test 3: 0.75
        sign <= '0';
        exp <= x"7E";
        mantisa <= "10000000000000000000000";

        wait for 10 ns;

        assert x = x"3F400000"
        report "Eroare la 0.75"
        severity error;


        -- Test 4: +0
        sign <= '0';
        is_zero <= '1';

        wait for 10 ns;

        assert x = x"00000000"
        report "Eroare la +0"
        severity error;


        -- Test 5: -0
        sign <= '1';

        wait for 10 ns;

        assert x = x"80000000"
        report "Eroare la -0"
        severity error;


        -- Test 6: +Inf
        sign <= '0';
        is_zero <= '0';
        is_inf <= '1';

        wait for 10 ns;

        assert x = x"7F800000"
        report "Eroare la +Inf"
        severity error;


        -- Test 7: -Inf
        sign <= '1';

        wait for 10 ns;

        assert x = x"FF800000"
        report "Eroare la -Inf"
        severity error;


        -- Test 8: NaN
        sign <= '0';
        is_inf <= '0';
        is_nan <= '1';

        wait for 10 ns;

        assert x = x"7FC00000"
        report "Eroare la NaN"
        severity error;


        report "Toate testele fp_pack au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
