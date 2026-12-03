
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_div_mant is
end tb_fp_div_mant;

architecture Behavioral of tb_fp_div_mant is

    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal start : std_logic := '0';

    signal mant_a, mant_b : std_logic_vector(23 downto 0)
        := (others => '0');

    signal mant_res : std_logic_vector(23 downto 0);

    signal g, r, s, shift_exp, done : std_logic;

begin

    clk <= not clk after 5 ns;

    uut : entity work.fp_div_mant
        port map (
            clk, rst, start,
            mant_a, mant_b,
            mant_res, g, r, s,
            shift_exp, done
        );

    process

        procedure test_div(
            a, b, expected : std_logic_vector(23 downto 0);
            eg, er, es, eshift : std_logic
        ) is
        begin

            wait until falling_edge(clk);

            mant_a <= a;
            mant_b <= b;
            start <= '1';

            wait until falling_edge(clk);
            start <= '0';

            wait until done = '1' for 400 ns;

            assert done = '1'
                report "Timeout!"
                severity failure;

            assert mant_res = expected
                report "Mantisa incorecta!"
                severity failure;

            assert g = eg and r = er and s = es
                report "GRS incorect!"
                severity failure;

            assert shift_exp = eshift
                report "Shift incorect!"
                severity failure;

        end procedure;

    begin

        wait for 12 ns;
        rst <= '0';

        -- Test 1: 1.5 / 1.0 = 1.5
        test_div(x"C00000", x"800000", x"C00000",
                 '0', '0', '0', '0');

        -- Test 2: 1.5 / 1.25 = 1.2
        test_div(x"C00000", x"A00000", x"999999",
                 '1', '0', '1', '0');

        -- Test 3: 1.0 / 1.5
        -- Mantisa normalizata = 1.3333...
        test_div(x"800000", x"C00000", x"AAAAAA",
                 '1', '0', '1', '1');

        report "Toate testele fp_div_mant au trecut!"
            severity note;

        wait;

    end process;

end Behavioral;
