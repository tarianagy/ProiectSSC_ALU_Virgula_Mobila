----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/18/2026 07:54:23 AM
-- Design Name: 
-- Module Name: fp_normalize - Behavioral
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
use IEEE.numeric_std.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_normalize is
  Port ( mant_result : in std_logic_vector(27 downto 0);
         exp_in: in std_logic_vector(7 downto 0);
         exp_out: out std_logic_vector(7 downto 0);
         mant_norm : out std_logic_vector(23 downto 0);
         
         g: out std_logic;
         r: out std_logic;
         s: out std_logic;
         
         is_zero: out std_logic;
         is_inf: out std_logic   
            );
end fp_normalize;

architecture Behavioral of fp_normalize is

signal count: std_logic_vector(4 downto 0);
signal all_zero: std_logic;

component lzc is
  generic(
    W: integer :=28
  );
  Port (v: in std_logic_vector(W-1 downto 0);
        count: out std_logic_vector(4 downto 0);
        all_zero: out std_logic
   );
   end component;
begin
  c1: lzc generic map(27) port map (mant_result(26 downto 0),count,all_zero);
  
  process(mant_result, exp_in, count, all_zero)
    variable tmp: unsigned(27 downto 0);
    variable e: integer;
    variable n: integer;
    variable lost: std_logic;
    
    begin
        tmp :=unsigned(mant_result);
        e := to_integer(unsigned(exp_in));
        n := to_integer(unsigned(count));
        
        exp_out <= (others => '0');
        mant_norm <= (others => '0');
        
        g<= '0';
        r<='0';
        s<='0';
        is_zero <= '0';
        is_inf <= '0';
        
        if tmp = to_unsigned(0,28) then
            is_zero <= '1';
        else
            if tmp(27) = '1' then -- carry dupa adunare
                lost := tmp(0);
                tmp := shift_right(tmp,1);
                tmp(0) := tmp (0) or lost;
                e := e + 1;
            elsif all_zero = '0' and n>0 then -- carry dupa scadere
                tmp := shift_left(tmp,n);
                e := e - n;
            end if;
            
            if e>=255 then
                is_inf <= '1';
            elsif e<1 then
                is_zero <= '1';
            else
                exp_out <= std_logic_vector(to_unsigned(e,8));
                mant_norm <= std_logic_vector(tmp(26 downto 3));
                
                g<= tmp(2);
                r<= tmp(1);
                s<= tmp(0);
            end if;
        end if;
        
      end process;
        

end Behavioral;
