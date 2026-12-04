library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_alu is
end tb_fp_alu;

architecture Behavioral of tb_fp_alu is

    signal clk : std_logic := '0';
    signal rst : std_logic := '1';
    signal start : std_logic := '0';

    signal a, b : std_logic_vector(31 downto 0)
        := (others => '0');

    signal op : std_logic_vector(1 downto 0) := "00";
    signal result : std_logic_vector(31 downto 0);
    signal done : std_logic;

begin

    clk <= not clk after 5 ns;

    uut: entity work.fp_alu
        port map(clk, rst, start, a, b, op, result, done);

    process

        procedure test_alu(
            x, y : std_logic_vector(31 downto 0);
            operation : std_logic_vector(1 downto 0);
            expected : std_logic_vector(31 downto 0)
        ) is
        begin

            wait until falling_edge(clk);

            a <= x;
            b <= y;
            op <= operation;
            start <= '1';

            wait until falling_edge(clk);
            start <= '0';

            if done /= '1' then
                wait until done = '1' for 500 ns;
            end if;

            assert done = '1'
                report "Timeout!"
                severity failure;

            assert result = expected
            report "Rezultat incorect!" &
           " A = " & to_hstring(x) &
           " B = " & to_hstring(y) &
           " OP = " & to_hstring(operation) &
           " Obtinut = " & to_hstring(result) &
           " Asteptat = " & to_hstring(expected)
    severity error;

            wait until rising_edge(clk);
            wait for 1 ns;

            assert done = '0'
                report "Done nu s-a dezactivat!"
                severity failure;

        end procedure;

    begin

        wait for 12 ns;
        rst <= '0';

        ----------------------------------------
        -- ADUNARE
        ----------------------------------------

        -- 2 + 3 = 5
        test_alu(x"40000000", x"40400000","00", x"40A00000");

        -- -2 + 3 = 1
        test_alu(x"C0000000", x"40400000","00", x"3F800000");

        -- 1.5 + 0.25 = 1.75
        test_alu(x"3FC00000", x"3E800000","00", x"3FE00000");

        -- 2 + (-2) = 0
        test_alu(x"40000000", x"C0000000","00", x"00000000");

        -- 0 + 2 = 2
        test_alu(x"00000000", x"40000000","00", x"40000000");

        -- Inf + 2 = Inf
        test_alu(x"7F800000", x"40000000","00", x"7F800000");

        -- Inf + (-Inf) = NaN
        test_alu(x"7F800000", x"FF800000","00", x"7FC00000");

        -- Overflow
        test_alu(x"7F7FFFFF", x"7F7FFFFF","00", x"7F800000");

        -- Rotunjire: ties to even
        test_alu(x"3F800000", x"33800000","00", x"3F800000");

        ----------------------------------------
        -- SCADERE
        ----------------------------------------

        -- 5 - 2 = 3
        test_alu(x"40A00000", x"40000000","01", x"40400000");

        -- 2 - 5 = -3
        test_alu(x"40000000", x"40A00000","01", x"C0400000");

        -- 2 - (-3) = 5
        test_alu(x"40000000", x"C0400000","01", x"40A00000");

        -- 3 - 3 = 0
        test_alu(x"40400000", x"40400000","01", x"00000000");

        -- Inf - Inf = NaN
        test_alu(x"7F800000", x"7F800000","01", x"7FC00000");

        -- Underflow (FTZ)
        test_alu(x"00800001", x"00800000","01", x"00000000");

        ----------------------------------------
        -- INMULTIRE
        ----------------------------------------

        -- 2 * 3 = 6
        test_alu(x"40000000", x"40400000","10", x"40C00000");

        -- -2 * 3 = -6
        test_alu(x"C0000000", x"40400000","10", x"C0C00000");

        -- -2 * -3 = 6
        test_alu(x"C0000000", x"C0400000","10", x"40C00000");

        -- 1.5 * 1.5 = 2.25
        test_alu(x"3FC00000", x"3FC00000","10", x"40100000");

        -- 1.75 * 2.3
        test_alu(x"3FE00000", x"40133333","10", x"4080CCCD");

        -- 0 * 3 = 0
        test_alu(x"00000000", x"40400000","10", x"00000000");

        -- -0 * 3 = -0
        test_alu(x"80000000", x"40400000","10", x"80000000");

        -- 0 * Inf = NaN
        test_alu(x"00000000", x"7F800000","10", x"7FC00000");

        -- Inf * -2 = -Inf
        test_alu(x"7F800000", x"C0000000","10", x"FF800000");

        -- Overflow
        test_alu(x"7F7FFFFF", x"40000000","10", x"7F800000");

        -- Underflow
        test_alu(x"00800000", x"3F000000","10", x"00000000");

        ----------------------------------------
        -- IMPARTIRE
        ----------------------------------------

        -- 6 / 2 = 3
        test_alu(x"40C00000", x"40000000","11", x"40400000");

        -- -6 / 2 = -3
        test_alu(x"C0C00000", x"40000000","11", x"C0400000");

        -- -6 / -2 = 3
        test_alu(x"C0C00000", x"C0000000","11", x"40400000");

        -- 3 / 2 = 1.5
        test_alu(x"40400000", x"40000000","11", x"3FC00000");

        -- 2 / 3: normalizare si rotunjire
        test_alu(x"40000000", x"40400000","11", x"3F2AAAAB");

        -- 1 / 3: rotunjire
        test_alu(x"3F800000", x"40400000","11", x"3EAAAAAB");

        -- 2 / 0 = Inf
        test_alu(x"40000000", x"00000000","11", x"7F800000");

        -- -2 / 0 = -Inf
        test_alu(x"C0000000", x"00000000","11", x"FF800000");

        -- 0 / 2 = 0
        test_alu(x"00000000", x"40000000","11", x"00000000");

        -- 0 / 0 = NaN
        test_alu(x"00000000", x"00000000","11", x"7FC00000");

        -- Inf / Inf = NaN
        test_alu(x"7F800000", x"7F800000","11", x"7FC00000");

        -- 2 / Inf = 0
        test_alu(x"40000000", x"7F800000","11", x"00000000");

        -- Inf / 2 = Inf
        test_alu(x"7F800000", x"40000000","11", x"7F800000");

        -- Overflow
        test_alu(x"7F7FFFFF", x"3F000000","11", x"7F800000");

        -- Underflow
        test_alu(x"00800000", x"40000000","11", x"00000000");

        ----------------------------------------
        -- NaN PENTRU TOATE OPERATIILE
        ----------------------------------------

        test_alu(x"7FC00000", x"40000000","00", x"7FC00000");

        test_alu(x"7FC00000", x"40000000","01", x"7FC00000");

        test_alu(x"7FC00000", x"40000000","10", x"7FC00000");

        test_alu(x"7FC00000", x"40000000","11", x"7FC00000");

        ----------------------------------------
        -- SCHIMBAREA OPERATIEI DUPA IMPARTIRE
        ----------------------------------------

        -- 2 + 2 = 4
        test_alu(x"40000000", x"40000000",
                 "00", x"40800000");

        -- 8 / 2 = 4
        test_alu(x"41000000", x"40000000", "11", x"40800000");

        -- 2 * 2 = 4
        test_alu(x"40000000", x"40000000", "10", x"40800000");

        report "Toate cele 48 de teste ALU au fost executate!"
            severity note;

        wait;

    end process;

end Behavioral;