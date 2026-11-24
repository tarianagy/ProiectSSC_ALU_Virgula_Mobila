
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_mul is
end tb_fp_mul;

architecture Behavioral of tb_fp_mul is

    signal a, b : std_logic_vector(31 downto 0);
    signal result : std_logic_vector(31 downto 0);

begin

    uut : entity work.fp_mul
        port map (
            a => a,
            b => b,
            res => result
        );

    process

        procedure test_mul(
            x, y, expected : std_logic_vector(31 downto 0)
        ) is
        begin

            a <= x;
            b <= y;

            wait for 10 ns;

            assert result = expected
                report "Eroare la inmultire!"
                severity failure;

        end procedure;

    begin

        -- Test 1: 2 * 3 = 6
        test_mul(x"40000000", x"40400000", x"40C00000");

        -- Test 2: -2 * 3 = -6
        test_mul(x"C0000000", x"40400000", x"C0C00000");

        -- Test 3: -2 * -3 = 6
        test_mul(x"C0000000", x"C0400000", x"40C00000");

        -- Test 4: 1.5 * 1.5 = 2.25
        test_mul(x"3FC00000", x"3FC00000", x"40100000");

        -- Test 5: 1.5 * 1.25 = 1.875
        test_mul(x"3FC00000", x"3FA00000", x"3FF00000");

        -- Test 6: 0 * 5 = 0
        test_mul(x"00000000", x"40A00000", x"00000000");

        -- Test 7: -0 * 3 = -0
        test_mul(x"80000000", x"40400000", x"80000000");

        -- Test 8: Inf * 2 = Inf
        test_mul(x"7F800000", x"40000000", x"7F800000");

        -- Test 9: Inf * -2 = -Inf
        test_mul(x"7F800000", x"C0000000", x"FF800000");

        -- Test 10: 0 * Inf = NaN
        test_mul(x"00000000", x"7F800000", x"7FC00000");

        -- Test 11: NaN * 2 = NaN
        test_mul(x"7FC00000", x"40000000", x"7FC00000");

        -- Test 12: Overflow
        test_mul(x"7F7FFFFF", x"40000000", x"7F800000");

        -- Test 13: Underflow (FTZ)
        test_mul(x"00800000", x"3F000000", x"00000000");

        -- Test 14: Rotunjire ties to even
        test_mul(x"3F800001", x"3FC00000", x"3FC00002");

        -- Test 15: Sticky bit
        test_mul(x"3F800001", x"3F800001", x"3F800002");

        -- Test 16: Carry dupa rotunjire
        test_mul(x"3F800001", x"3FFFFFFE", x"40000000");

        -- Test 17: Subnormal tratat ca zero (FTZ)
        test_mul(x"00000001", x"40000000", x"00000000");

        report "Toate testele fp_mul au trecut!"
            severity note;

        wait;

    end process;

end Behavioral;
