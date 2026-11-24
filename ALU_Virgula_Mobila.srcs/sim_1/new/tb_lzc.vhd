
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_lzc is
end tb_lzc;

architecture Behavioral of tb_lzc is

    -- Semnale pentru LZC pe 8 biti
    signal v8 : std_logic_vector(7 downto 0) := (others => '0');
    signal count8 : std_logic_vector(4 downto 0);
    signal all_zero8 : std_logic;

    -- Semnale pentru LZC pe 28 de biti
    signal v28 : std_logic_vector(27 downto 0) := (others => '0');
    signal count28 : std_logic_vector(4 downto 0);
    signal all_zero28 : std_logic;

begin

    -- LZC pe 8 biti
    uut8: entity work.lzc
        generic map (
            W => 8
        )
        port map (
            v => v8,
            count => count8,
            all_zero => all_zero8
        );

    -- LZC pe 28 de biti
    uut28: entity work.lzc
        generic map (
            W => 28
        )
        port map (
            v => v28,
            count => count28,
            all_zero => all_zero28
        );

    process
    begin

        -- Test 1: primul bit este 1
        v8 <= "10000000";
        wait for 10 ns;

        assert count8 = "00000" and all_zero8 = '0'
        report "Eroare test 1"
        severity error;


        -- Test 2: un zero la inceput
        v8 <= "01000000";
        wait for 10 ns;

        assert count8 = "00001" and all_zero8 = '0'
        report "Eroare test 2"
        severity error;


        -- Test 3: doua zerouri la inceput
        v8 <= "00101100";
        wait for 10 ns;

        assert count8 = "00010" and all_zero8 = '0'
        report "Eroare test 3"
        severity error;


        -- Test 4: trei zerouri la inceput
        v8 <= "00010110";
        wait for 10 ns;

        assert count8 = "00011" and all_zero8 = '0'
        report "Eroare test 4"
        severity error;


        -- Test 5: sapte zerouri la inceput
        v8 <= "00000001";
        wait for 10 ns;

        assert count8 = "00111" and all_zero8 = '0'
        report "Eroare test 5"
        severity error;


        -- Test 6: toti bitii sunt zero
        v8 <= "00000000";
        wait for 10 ns;

        assert count8 = "01000" and all_zero8 = '1'
        report "Eroare test 6"
        severity error;


        -- Test 7: LZC pe 28 biti, fara zerouri
        v28 <= x"8000000";
        wait for 10 ns;

        assert count28 = "00000" and all_zero28 = '0'
        report "Eroare test 7"
        severity error;


        -- Test 8: LZC pe 28 biti, un zero
        v28 <= x"4000000";
        wait for 10 ns;

        assert count28 = "00001" and all_zero28 = '0'
        report "Eroare test 8"
        severity error;


        -- Test 9: LZC pe 28 biti, 27 zerouri
        v28 <= x"0000001";
        wait for 10 ns;

        assert count28 = "11011" and all_zero28 = '0'
        report "Eroare test 9"
        severity error;


        -- Test 10: LZC pe 28 biti, tot zero
        v28 <= x"0000000";
        wait for 10 ns;

        assert count28 = "11100" and all_zero28 = '1'
        report "Eroare test 10"
        severity error;


        report "Toate testele LZC au trecut!"
        severity note;

        wait;

    end process;

end Behavioral;
