----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/24/2026 12:59:24 PM
-- Design Name: 
-- Module Name: fp_mul - Behavioral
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

entity fp_mul is
  Port (
        a: in std_logic_vector(31 downto 0);  
        b: in std_logic_vector(31 downto 0); 
        res: out std_logic_vector(31 downto 0)
   );
end fp_mul;

architecture Behavioral of fp_mul is
--semnale pt unpack
signal sa,sb: std_logic;
signal exp_a, exp_b: std_logic_vector(7 downto 0); 
signal mant_a, mant_b: std_logic_vector(23 downto 0);
signal za,zb,ia,ib,na,nb: std_logic;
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

signal sign_mul: std_logic; 
signal exp_mul: integer range -127 to 383; 
component fp_mul_sign_exp is
  Port ( 
        sign_a: in std_logic;
        sign_b: in std_logic; 
        exp_a: in std_logic_vector(7 downto 0);
        exp_b: in std_logic_vector(7 downto 0);
        sign_res: out std_logic;
        exp_res: out integer range -127 to 383
        );
end component;

signal mant_mul: std_logic_vector(23 downto 0);
signal g,r,s,shift: std_logic;
component fp_mul_mant is
  Port (mant_a: in std_logic_vector(23 downto 0); 
        mant_b: in std_logic_vector(23 downto 0); 
        mant_res: out std_logic_vector(23 downto 0);
        g: out std_logic; 
        r: out std_logic; 
        s: out std_logic; 
        shift_exp: out std_logic
  );
end component; 

signal exp_norm: std_logic_vector(7 downto 0); 
signal mant_norm: std_logic_vector(23 downto 0); 
signal zero_norm, inf_norm: std_logic;
component fp_mul_normalize is
  Port (
            exp_in: in integer range -127 to 383; 
            mant_in: in std_logic_vector(23 downto 0);
            shift: in std_logic;  
            g: in std_logic; 
            r: in std_logic; 
            s: in std_logic; 
            exp_out: out std_logic_vector(7 downto 0); 
            mant_out: out std_logic_vector(23 downto 0); 
            is_zero: out std_logic;  
            is_inf: out std_logic
   );
end component;

signal zero_final, inf_final, nan_final: std_logic; 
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
c1: fp_unpack port map(a,sa,exp_a,mant_a,za,ia,na); 
c2: fp_unpack port map(b,sb,exp_b,mant_b,zb,ib,nb);
c3: fp_mul_sign_exp port map(sa,sb,exp_a,exp_b,sign_mul,exp_mul);
c4: fp_mul_mant port map(mant_a,mant_b,mant_mul,g,r,s,shift);
c5: fp_mul_normalize port map(exp_mul,mant_mul,shift,g,r,s,exp_norm,mant_norm,zero_norm,inf_norm);
c6: fp_pack port map(res, sign_mul, exp_norm,mant_norm(22 downto 0),zero_final,inf_final,nan_final);

process(za,zb,ia,ib,na,nb,zero_norm,inf_norm)
begin
    zero_final <= '0';
    inf_final <= '0';
    nan_final <= '0';
    
    if na = '1' or nb = '1' or (za = '1' and ib = '1') or (zb='1' and ia = '1') then 
        nan_final <= '1'; 
    elsif  ia='1' or ib='1' then
        inf_final <= '1';
    elsif za='1' or zb='1' then
        zero_final <= '1';
    else
        zero_final <= zero_norm;
        inf_final <= inf_norm;
    end if;
end process;

end Behavioral;

