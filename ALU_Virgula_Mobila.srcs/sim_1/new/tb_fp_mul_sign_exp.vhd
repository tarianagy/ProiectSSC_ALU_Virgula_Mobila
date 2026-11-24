
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_mul_sign_exp is
end tb_fp_mul_sign_exp;

architecture Behavioral of tb_fp_mul_sign_exp is

    signal sign_a, sign_b : std_logic := '0';
    signal exp_a, exp_b : std_logic_vector(7 downto 0);

    signal sign_result : std_logic;
    signal exp_result : integer range -127 to 383;

begin

    uut: entity work.fp_mul_sign_exp
        port map (
            sign_a => sign_a,
            sign_b => sign_b,
            exp_a => exp_a,
            exp_b => exp_b,
            sign_res => sign_result,
            exp_res => exp_result
        );

    process
    begin

        -- Test 1: 1.5 * 2.0
        sign_a <= '0';
        sign_b <= '0';
        exp_a <= x"7F";
        exp_b <= x"80";

        wait for 10 ns;

        assert sign_result = '0' and exp_result = 128
        report "Eroare test 1"
        severity error;


        -- Test 2: -2.0 * 3.0
        sign_a <= '1';
        sign_b <= '0';
        exp_a <= x"80";
        exp_b <= x"80";

        wait for 10 ns;

        assert sign_result = '1' and exp_result = 129
        report "Eroare test 2"
        severity error;


        -- Test 3: -2.0 * -0.5
        sign_a <= '1';
        sign_b <= '1';
        exp_a <= x"80";
        exp_b <= x"7E";

        wait for 10 ns;

        assert sign_result = '0' and exp_result = 127
        report "Eroare test 3"
        severity error;


        report "Toate testele au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
