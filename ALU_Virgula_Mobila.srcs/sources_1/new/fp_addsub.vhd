----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/18/2026 08:22:08 AM
-- Design Name: 
-- Module Name: fp_addsub - Behavioral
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
use IEEE.numeric_std.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity fp_addsub is
  Port ( a: in std_logic_vector(31 downto 0);
         b: in std_logic_vector(31 downto 0);
         op: in std_logic; 
         result: out std_logic_vector(31 downto 0)
            );
end fp_addsub;

architecture Behavioral of fp_addsub is
signal sign_a, sign_b, zero_a, zero_b, inf_a, inf_b, nan_a, nan_b: std_logic;
signal exp_a, exp_b: std_logic_vector(7 downto 0);
signal mant_a,mant_b: std_logic_vector(23 downto 0);
signal sign_big:std_logic;
signal exp_big, exp_small, exp_diff: std_logic_vector(7 downto 0);
signal mant_big, mant_small: std_logic_vector(23 downto 0);
signal eff_sub: std_logic;
signal aligned: std_logic_vector(26 downto 0);
signal mant_result: std_logic_vector(27 downto 0);
signal exp_norm: std_logic_vector(7 downto 0);
signal mant_norm: std_logic_vector(23 downto 0);
signal g,r,s: std_logic;
signal zero_norm, inf_norm: std_logic;
signal mant_round: std_logic_vector(23 downto 0);
signal carry_round, inexact: std_logic; 
signal sign_final: std_logic;
signal exp_final: std_logic_vector(7 downto 0);
signal mant_final: std_logic_vector(22 downto 0); 
signal zero_final, inf_final, nan_final: std_logic;

component fp_unpack is
  Port ( 
        x: in std_logic_vector(31 downto 0);
        sign: out std_logic;
        exp: out std_logic_vector(7 downto 0);
        mantisa: out std_logic_vector(23 downto 0);
        is_zero: out std_logic;
        is_inf: out std_logic;
        is_nan: out std_logic
  );
end component;
component fp_compare_swap is
  Port ( 
            sign_a: in std_logic;
            exp_a: in std_logic_vector(7 downto 0);
            mant_a: in std_logic_vector (23 downto 0);
            sign_b: in std_logic;
            exp_b: in std_logic_vector(7 downto 0);
            mant_b: in std_logic_vector(23 downto 0);
            opp: in std_logic; --0 adunare 1 scadere
            
            sign_big: out std_logic;
            exp_big: out std_logic_vector(7 downto 0);
            mant_big: out std_logic_vector(23 downto 0);
            exp_small: out std_logic_vector(7 downto 0);
            mant_small: out std_logic_vector(23 downto 0);
            exp_diff: out std_logic_vector(7 downto 0); --exp_big - exp_small (>=0)
            eff_sub: out std_logic --1 = mantisele se scad efectiv    
        );
end component;

component fp_align is
  Port (mant_small: in std_logic_vector(23 downto 0);
        exp_diff: in std_logic_vector(7 downto 0);
        aligned: out std_logic_vector(26 downto 0) --26-3 mantisa - g - r - s
        );
end component;

component fp_mant_addsub is
  Port ( 
        mant_big : in std_logic_vector(23 downto 0);
        mant_small_al : in std_logic_vector(26 downto 0);
        eff_sub: in std_logic;
        mant_result: out std_logic_vector(27 downto 0)
        );
end component;

component fp_normalize is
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
end component;

component fp_round is
  Port ( mant: in std_logic_vector(23 downto 0);
         g: in std_logic;
         r: in std_logic;
         s:in std_logic;
         mant_out: out std_logic_vector(23 downto 0);
         carry: out std_logic;
         inexact: out std_logic);
end component;

component fp_pack is
  Port (
        x: out std_logic_vector(31 downto 0);
        sign: in std_logic;
        exp: in std_logic_vector(7 downto 0);
        mantisa: in std_logic_vector(22 downto 0);
        is_zero: in std_logic;
        is_inf: in std_logic;
        is_nan: in std_logic
  
   );
end component;
begin
c1: fp_unpack port map(a, sign_a, exp_a ,mant_a, zero_a, inf_a, nan_a);
c2: fp_unpack port map(b, sign_b, exp_b, mant_b, zero_b, inf_b, nan_b);
c3: fp_compare_swap port map(sign_a,exp_a,mant_a, sign_b, exp_b, mant_b, op, sign_big, exp_big,mant_big,exp_small,mant_small,exp_diff,eff_sub);
c4: fp_align port map(mant_small,exp_diff,aligned);
c5: fp_mant_addsub port map(mant_big,aligned,eff_sub,mant_result);
c6: fp_normalize port map(mant_result,exp_big,exp_norm,mant_norm,g,r,s,zero_norm,inf_norm);
c7: fp_round port map(mant_norm,g,r,s,mant_round,carry_round,inexact);
c8: fp_pack port map(result, sign_final, exp_final,mant_final,zero_final, inf_final, nan_final);

process(sign_a,sign_b,op,zero_a,zero_b,inf_a,inf_b,nan_a,nan_b,sign_big, exp_norm, mant_round,mant_result, zero_norm, inf_norm,carry_round)
    
    begin
       sign_final <= sign_big;
       exp_final <= exp_norm;
       mant_final <= mant_round(22 downto 0);
       zero_final <= zero_norm;
       inf_final <= inf_norm;
       nan_final <= '0';
       
       if nan_a = '1' or nan_b='1' then
            nan_final <= '1';
       elsif inf_a='1' and inf_b = '1' then
            if sign_a /=(sign_b xor op) then
                nan_final <= '1';
            else
                inf_final <= '1';
                sign_final <= sign_a;
            end if;
            
       elsif inf_a = '1' then
        inf_final <= '1';
        sign_final <= sign_a;
        
       elsif inf_b = '1' then
        inf_final <= '1';
        sign_final <= sign_b xor op;
        
       elsif zero_a = '1' and zero_b = '1' then
        zero_final <= '1';
        if sign_a = (sign_b xor op) then
            sign_final <= sign_a;
        else
            sign_final <= '0';
        end if;
        
        elsif mant_result = x"0000000" then
            zero_final <= '1';
            sign_final <= '0';
            
        elsif carry_round = '1'and zero_norm = '0' and inf_norm = '0' then
            if exp_norm = x"FF" then
                inf_final <= '1';
            else
                exp_final <= std_logic_vector(unsigned(exp_norm)+1);
            end if;
       end if;
         
         
end process;

end Behavioral;
