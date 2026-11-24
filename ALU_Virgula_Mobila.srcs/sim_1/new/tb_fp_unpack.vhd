library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_fp_unpack is
end tb_fp_unpack;

architecture sim of tb_fp_unpack is
  signal x       : std_logic_vector(31 downto 0) := (others => '0');
  signal sign    : std_logic;
  signal exp     : std_logic_vector(7 downto 0);
  signal mantisa : std_logic_vector(23 downto 0);
  signal is_zero : std_logic;
  signal is_inf  : std_logic;
  signal is_nan  : std_logic;
begin

  uut : entity work.fp_unpack
    port map (
      x       => x,
      sign    => sign,
      exp     => exp,
      mantisa => mantisa,
      is_zero => is_zero,
      is_inf  => is_inf,
      is_nan  => is_nan
    );

  stim : process

    -- aplica o intrare, asteapta, apoi compara toate iesirile cu cele asteptate
    procedure check(
      constant in_x   : in std_logic_vector(31 downto 0);
      constant e_sign : in std_logic;
      constant e_exp  : in std_logic_vector(7 downto 0);
      constant e_mant : in std_logic_vector(23 downto 0);
      constant e_zero : in std_logic;
      constant e_inf  : in std_logic;
      constant e_nan  : in std_logic;
      constant name   : in string) is
    begin
      x <= in_x;
      wait for 10 ns;
      assert sign = e_sign and exp = e_exp and mantisa = e_mant
             and is_zero = e_zero and is_inf = e_inf and is_nan = e_nan
        report "EROARE la " & name
        severity error;
    end procedure;

  begin
    --     x            sign  exp     mantisa   zero  inf   nan   nume
    check(x"3F800000", '0', x"7F", x"800000", '0',  '0',  '0',  "1.0");
    check(x"C0200000", '1', x"80", x"A00000", '0',  '0',  '0',  "-2.5");
    check(x"00000000", '0', x"00", x"000000", '1',  '0',  '0',  "+0");
    check(x"80000000", '1', x"00", x"000000", '1',  '0',  '0',  "-0");
    check(x"00000001", '0', x"00", x"000000", '1',  '0',  '0',  "denormalizat");
    check(x"7F800000", '0', x"FF", x"000000", '0',  '1',  '0',  "+inf");
    check(x"FF800000", '1', x"FF", x"000000", '0',  '1',  '0',  "-inf");
    check(x"7FC00000", '0', x"FF", x"000000", '0',  '0',  '1',  "NaN canonic");
    check(x"7F800001", '0', x"FF", x"000000", '0',  '0',  '1',  "NaN cu fractie mica");

    report "Test fp_unpack terminat" severity note;
    wait;
  end process;

end sim;