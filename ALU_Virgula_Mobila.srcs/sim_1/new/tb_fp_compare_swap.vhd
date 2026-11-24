
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_compare_swap is
end tb_fp_compare_swap;

architecture Behavioral of tb_fp_compare_swap is

    signal sign_a, sign_b, opp : std_logic := '0';
    signal exp_a, exp_b : std_logic_vector(7 downto 0);
    signal mant_a, mant_b : std_logic_vector(23 downto 0);

    signal sign_big : std_logic;
    signal exp_big, exp_small, exp_diff :
           std_logic_vector(7 downto 0);

    signal mant_big, mant_small :
           std_logic_vector(23 downto 0);

    signal eff_sub : std_logic;

begin

    uut: entity work.fp_compare_swap
        port map (
            sign_a => sign_a,
            exp_a => exp_a,
            mant_a => mant_a,

            sign_b => sign_b,
            exp_b => exp_b,
            mant_b => mant_b,

            opp => opp,

            sign_big => sign_big,
            exp_big => exp_big,
            mant_big => mant_big,

            exp_small => exp_small,
            mant_small => mant_small,

            exp_diff => exp_diff,
            eff_sub => eff_sub
        );

    process
    begin

        -- Test 1: A = 2, B = 1, operatie A+B
        sign_a <= '0';
        exp_a <= x"80";
        mant_a <= x"800000";

        sign_b <= '0';
        exp_b <= x"7F";
        mant_b <= x"800000";

        opp <= '0';
        wait for 10 ns;

        assert exp_big = x"80" and
               exp_small = x"7F" and
               exp_diff = x"01" and
               sign_big = '0' and
               eff_sub = '0'
        report "Eroare test 1"
        severity error;


        -- Test 2: A = 2, B = 1, operatie A-B
        opp <= '1';
        wait for 10 ns;

        assert eff_sub = '1' and
               sign_big = '0'
        report "Eroare test 2"
        severity error;


        -- Test 3: A = 1, B = -2
        exp_a <= x"7F";
        exp_b <= x"80";
        sign_b <= '1';
        opp <= '0';
        wait for 10 ns;

        assert exp_big = x"80" and
               exp_small = x"7F" and
               sign_big = '1' and
               eff_sub = '1'
        report "Eroare test 3"
        severity error;


        -- Test 4: A = 1, B = -2, operatie A-B
        opp <= '1';
        wait for 10 ns;

        assert sign_big = '0' and
               eff_sub = '0'
        report "Eroare test 4"
        severity error;


        -- Test 5: exponenti egali, mantise diferite
        exp_a <= x"7F";
        exp_b <= x"7F";

        mant_a <= x"900000";
        mant_b <= x"800000";

        opp <= '0';
        wait for 10 ns;

        assert mant_big = x"900000" and
               mant_small = x"800000" and
               exp_diff = x"00"
        report "Eroare test 5"
        severity error;


        report "Toate testele fp_compare_swap au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
