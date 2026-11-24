----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 10/28/2026 05:07:12 PM
-- Design Name: 
-- Module Name: fp_unpack - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_unpack is
  Port ( 
        x: in std_logic_vector(31 downto 0);
        sign: out std_logic;
        exp: out std_logic_vector(7 downto 0);
        mantisa: out std_logic_vector(23 downto 0);
        is_zero: out std_logic;
        is_inf: out std_logic;
        is_nan: out std_logic
  );
end fp_unpack;

architecture Behavioral of fp_unpack is

begin
 
  sign<= x(31);
  exp <= x(30 downto 23);
  
  process(x)
  begin
    mantisa <= (others => '0');
    is_zero <= '0';
    is_inf <= '0';
    is_nan <= '0';
    
    if x(30 downto 23) = x"00" then
        is_zero <= '1';
    elsif x(30 downto 23) = x"FF" then
        if x(22 downto 0) = "00000000000000000000000" then
            is_inf <= '1';
        else
            is_nan <= '1';
        end if;
    else
        mantisa <= '1' & x(22 downto 0);
    end if; 
    
  end process;
 
end Behavioral;
 