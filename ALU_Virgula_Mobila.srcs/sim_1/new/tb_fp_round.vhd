
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_round is
end tb_fp_round;

architecture Behavioral of tb_fp_round is

    signal mant : std_logic_vector(23 downto 0)
                  := (others => '0');

    signal g : std_logic := '0';
    signal r : std_logic := '0';
    signal s : std_logic := '0';

    signal mant_out : std_logic_vector(23 downto 0);
    signal carry : std_logic;
    signal inexact : std_logic;

begin

    uut: entity work.fp_round
        port map (
            mant => mant,
            g => g,
            r => r,
            s => s,
            mant_out => mant_out,
            carry => carry,
            inexact => inexact
        );

    process
    begin

        -- Test 1: numar exact, fara rotunjire
        mant <= x"800000";
        g <= '0'; r <= '0'; s <= '0';
        wait for 10 ns;

        assert mant_out = x"800000" and
               carry = '0' and inexact = '0'
        report "Eroare test 1"
        severity error;


        -- Test 2: egalitate, mantisa para
        mant <= x"800000";
        g <= '1'; r <= '0'; s <= '0';
        wait for 10 ns;

        assert mant_out = x"800000" and
               carry = '0' and inexact = '1'
        report "Eroare test 2"
        severity error;


        -- Test 3: egalitate, mantisa impara
        mant <= x"800001";
        g <= '1'; r <= '0'; s <= '0';
        wait for 10 ns;

        assert mant_out = x"800002"
        report "Eroare test 3"
        severity error;


        -- Test 4: sticky bit activ
        mant <= x"800000";
        g <= '1'; r <= '0'; s <= '1';
        wait for 10 ns;

        assert mant_out = x"800001"
        report "Eroare test 4"
        severity error;


        -- Test 5: round bit activ
        mant <= x"800000";
        g <= '1'; r <= '1'; s <= '0';
        wait for 10 ns;

        assert mant_out = x"800001"
        report "Eroare test 5"
        severity error;


        -- Test 6: overflow al mantisei
        mant <= x"FFFFFF";
        g <= '1'; r <= '0'; s <= '0';
        wait for 10 ns;

        assert mant_out = x"800000" and
               carry = '1'
        report "Eroare test 6"
        severity error;


        -- Test 7: guard = 0, nu rotunjim
        mant <= x"800001";
        g <= '0'; r <= '1'; s <= '1';
        wait for 10 ns;

        assert mant_out = x"800001" and
               inexact = '1'
        report "Eroare test 7"
        severity error;


        report "Toate testele fp_round au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
