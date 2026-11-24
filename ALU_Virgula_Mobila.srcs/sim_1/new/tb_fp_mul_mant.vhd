
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_mul_mant is
end tb_fp_mul_mant;

architecture Behavioral of tb_fp_mul_mant is

    signal mant_a, mant_b : std_logic_vector(23 downto 0);
    signal mant_out : std_logic_vector(23 downto 0);

    signal g, r, s : std_logic;
    signal shift_exp : std_logic;

begin

    uut: entity work.fp_mul_mant
        port map (
            mant_a => mant_a,
            mant_b => mant_b,
            mant_res => mant_out,
            g => g,
            r => r,
            s => s,
            shift_exp => shift_exp
        );

    process
    begin

        -- Test 1: 1.0 * 1.0 = 1.0
        mant_a <= x"800000";
        mant_b <= x"800000";

        wait for 10 ns;

        assert mant_out = x"800000" and shift_exp = '0'
        report "Eroare test 1"
        severity error;


        -- Test 2: 1.5 * 1.5 = 2.25
        mant_a <= x"C00000";
        mant_b <= x"C00000";

        wait for 10 ns;

        assert mant_out = x"900000" and shift_exp = '1'
        report "Eroare test 2"
        severity error;


        -- Test 3: 1.5 * 1.25 = 1.875
        mant_a <= x"C00000";
        mant_b <= x"A00000";

        wait for 10 ns;

        assert mant_out = x"F00000" and shift_exp = '0'
        report "Eroare test 3"
        severity error;


        -- Test 4: verificare Sticky
        mant_a <= x"800001";
        mant_b <= x"800001";

        wait for 10 ns;

        assert mant_out = x"800002" and
               g = '0' and r = '0' and s = '1'
        report "Eroare test 4"
        severity error;


        -- Test 5: verificare G si S
        mant_a <= x"800001";
        mant_b <= x"C00001";

        wait for 10 ns;

        assert mant_out = x"C00002" and
               g = '1' and r = '0' and s = '1'
        report "Eroare test 5"
        severity error;


        report "Toate testele fp_mul_mant au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
