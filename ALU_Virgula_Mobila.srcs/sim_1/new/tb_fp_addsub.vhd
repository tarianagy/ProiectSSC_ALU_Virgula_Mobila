
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_addsub is
end tb_fp_addsub;

architecture Behavioral of tb_fp_addsub is

    signal a : std_logic_vector(31 downto 0)
               := (others => '0');

    signal b : std_logic_vector(31 downto 0)
               := (others => '0');

    signal op : std_logic := '0';

    signal result : std_logic_vector(31 downto 0);

begin

    uut: entity work.fp_addsub
        port map (
            a => a,
            b => b,
            op => op,
            result => result
        );

    process
    begin

        -- Test 1: 1 + 2 = 3
        a <= x"3F800000";
        b <= x"40000000";
        op <= '0';
        wait for 10 ns;

        assert result = x"40400000"
        report "Eroare test 1"
        severity error;


        -- Test 2: 5 - 3 = 2
        a <= x"40A00000";
        b <= x"40400000";
        op <= '1';
        wait for 10 ns;

        assert result = x"40000000"
        report "Eroare test 2"
        severity error;


        -- Test 3: 2.5 + 1.75 = 4.25
        a <= x"40200000";
        b <= x"3FE00000";
        op <= '0';
        wait for 10 ns;

        assert result = x"40880000"
        report "Eroare test 3"
        severity error;


        -- Test 4: 1 - 1 = 0
        a <= x"3F800000";
        b <= x"3F800000";
        op <= '1';
        wait for 10 ns;

        assert result = x"00000000"
        report "Eroare test 4"
        severity error;


        -- Test 5: -1 + -1 = -2
        a <= x"BF800000";
        b <= x"BF800000";
        op <= '0';
        wait for 10 ns;

        assert result = x"C0000000"
        report "Eroare test 5"
        severity error;


        -- Test 6: Inf + (-Inf) = NaN
        a <= x"7F800000";
        b <= x"FF800000";
        op <= '0';
        wait for 10 ns;

        assert result = x"7FC00000"
        report "Eroare test 6"
        severity error;


        -- Test 7: Overflow
        a <= x"7F7FFFFF";
        b <= x"7F7FFFFF";
        op <= '0';
        wait for 10 ns;

        assert result = x"7F800000"
        report "Eroare test 7"
        severity error;


        -- Test 8: subnormal tratat ca zero
        a <= x"00000001";
        b <= x"3F800000";
        op <= '0';
        wait for 10 ns;

        assert result = x"3F800000"
        report "Eroare test 8"
        severity error;


        -- Test 9: tie to even
        a <= x"3F800000";
        b <= x"33800000";
        op <= '0';
        wait for 10 ns;

        assert result = x"3F800000"
        report "Eroare test 9"
        severity error;


        -- Test 10: tie cu mantisa impara
        a <= x"3F800001";
        b <= x"33800000";
        op <= '0';
        wait for 10 ns;

        assert result = x"3F800002"
        report "Eroare test 10"
        severity error;


        report "Toate testele fp_addsub au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
