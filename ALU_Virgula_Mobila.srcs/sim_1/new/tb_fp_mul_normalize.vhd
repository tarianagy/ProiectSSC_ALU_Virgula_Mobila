
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_mul_normalize is
end tb_fp_mul_normalize;

architecture Behavioral of tb_fp_mul_normalize is

    signal exp_in : integer range -127 to 383 := 127;
    signal mant_in : std_logic_vector(23 downto 0);

    signal shift_exp : std_logic := '0';

    signal g, r, s : std_logic := '0';

    signal exp_out : std_logic_vector(7 downto 0);
    signal mant_out : std_logic_vector(23 downto 0);

    signal is_zero, is_inf : std_logic;

begin

    uut: entity work.fp_mul_normalize
        port map (
            exp_in => exp_in,
            mant_in => mant_in,
            shift => shift_exp,

            g => g,
            r => r,
            s => s,

            exp_out => exp_out,
            mant_out => mant_out,

            is_zero => is_zero,
            is_inf => is_inf
        );

    process
    begin

        -- Test 1: fara normalizare si rotunjire
        exp_in <= 127;
        mant_in <= x"C00000";
        shift_exp <= '0';

        g <= '0';
        r <= '0';
        s <= '0';

        wait for 10 ns;

        assert exp_out = x"7F" and mant_out = x"C00000"
        report "Eroare test 1"
        severity failure;


        -- Test 2: normalizare dupa inmultire
        exp_in <= 127;
        mant_in <= x"900000";
        shift_exp <= '1';

        wait for 10 ns;

        assert exp_out = x"80" and mant_out = x"900000"
        report "Eroare test 2"
        severity failure;


        -- Test 3: rotunjire ties to even
        exp_in <= 127;
        mant_in <= x"800001";
        shift_exp <= '0';

        g <= '1';
        r <= '0';
        s <= '0';

        wait for 10 ns;

        assert exp_out = x"7F" and mant_out = x"800002"
        report "Eroare test 3"
        severity failure;


        -- Test 4: carry dupa rotunjire
        exp_in <= 127;
        mant_in <= x"FFFFFF";

        g <= '1';
        r <= '0';
        s <= '0';

        wait for 10 ns;

        assert exp_out = x"80" and mant_out = x"800000"
        report "Eroare test 4"
        severity failure;


        -- Test 5: overflow dupa normalizare
        exp_in <= 254;
        mant_in <= x"900000";
        shift_exp <= '1';

        g <= '0';
        r <= '0';
        s <= '0';

        wait for 10 ns;

        assert is_inf = '1' and is_zero = '0'
        report "Eroare test 5"
        severity failure;


        -- Test 6: underflow
        exp_in <= -5;
        mant_in <= x"800000";
        shift_exp <= '0';

        wait for 10 ns;

        assert is_zero = '1' and is_inf = '0'
        report "Eroare test 6"
        severity failure;


        -- Test 7: overflow dupa rotunjire
        exp_in <= 254;
        mant_in <= x"FFFFFF";

        g <= '1';
        r <= '0';
        s <= '0';

        wait for 10 ns;

        assert is_inf = '1' and is_zero = '0'
        report "Eroare test 7"
        severity failure;


        report "Toate testele au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
