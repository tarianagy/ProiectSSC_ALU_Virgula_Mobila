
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

    uut : entity work.fp_alu
        port map (
            clk => clk,
            rst => rst,
            start => start,
            a => a,
            b => b,
            op => op,
            result => result,
            done => done
        );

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

            wait until rising_edge(clk);
            wait for 1 ns;

            assert result = expected
                report "Rezultat ALU incorect!"
                severity failure;

            assert done = '1'
                report "Done nu este activ!"
                severity failure;

            start <= '0';

            wait until rising_edge(clk);
            wait for 1 ns;

            assert done = '0'
                report "Done nu s-a dezactivat!"
                severity failure;

        end procedure;

    begin

        -- Reset
        wait until rising_edge(clk);
        wait for 1 ns;

        rst <= '0';

        -- Test 1: 2 + 3 = 5
        test_alu(x"40000000", x"40400000",
                 "00", x"40A00000");

        -- Test 2: 5 - 2 = 3
        test_alu(x"40A00000", x"40000000",
                 "01", x"40400000");

        -- Test 3: 2 * 3 = 6
        test_alu(x"40000000", x"40400000",
                 "10", x"40C00000");

        -- Test 4: -2 * 3 = -6
        test_alu(x"C0000000", x"40400000",
                 "10", x"C0C00000");

        -- Test 5: 1.5 * 1.5 = 2.25
        test_alu(x"3FC00000", x"3FC00000",
                 "10", x"40100000");

        -- Test 6: Operatie neimplementata
        test_alu(x"40000000", x"40400000",
                 "11", x"7FC00000");

        report "Toate testele ALU au trecut!"
            severity note;

        wait;

    end process;

end Behavioral;
