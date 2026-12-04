----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/03/2026 10:46:57 AM
-- Design Name: 
-- Module Name: fp_div - Behavioral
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

entity fp_div is
  Port (clk: in std_logic;  
        rst: in std_logic; 
        start: in std_logic; 
        a: in std_logic_vector(31 downto 0);
        b: in std_logic_vector(31 downto 0); 
        res: out std_logic_vector(31 downto 0); 
        done: out std_logic
   );
end fp_div;


architecture Behavioral of fp_div is
signal sa,sb: std_logic; 
signal exp_a,exp_b: std_logic_vector(7 downto 0);
signal mant_a,mant_b: std_logic_vector(23 downto 0); 
signal za,zb,ia,ib,na,nb: std_logic; 

signal sign_div, sign_reg: std_logic; 
signal exp_div,exp_reg: integer range -128 to 382;  

signal mant_div: std_logic_vector(23 downto 0);
signal g,r,s,shift: std_logic; 
signal start_mant, done_mant: std_logic; 

signal exp_norm: std_logic_vector(7 downto 0); 
signal mant_norm: std_logic_vector(23 downto 0); 
signal zero_norm, inf_norm: std_logic; 

signal busy: std_logic;  
signal res_div: std_logic_vector(31 downto 0);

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

component fp_div_normalize is
  Port (exp_in: in integer range -127 to 382; 
        mant_in: std_logic_vector(23 downto 0);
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

component fp_div_mant is
  Port (clk: in std_logic; 
        rst: in std_logic;
        start: in std_logic;
        mant_a: in std_logic_vector(23 downto 0);
        mant_b: in std_logic_vector(23 downto 0);
        mant_res: out std_logic_vector(23 downto 0);
        g: out std_logic;
        r: out std_logic; 
        s: out std_logic; 
        shift_exp: out std_logic; 
        done: out std_logic
  );
end component;

component fp_div_sign_exp is
  Port ( 
        sign_a: in std_logic;
        sign_b: in std_logic;
        exp_a: in std_logic_vector(7 downto 0);
        exp_b: in std_logic_vector(7 downto 0);
        exp_res: out integer range -128 to 382;
        sign_res: out std_logic
        );
end component;
begin
    c1: fp_unpack port map(a,sa,exp_a,mant_a,za,ia,na);
    c2: fp_unpack port map(b,sb,exp_b,mant_b,zb,ib,nb);
    c3: fp_div_sign_exp port map (sa,sb,exp_a,exp_b,exp_div,sign_div);
    c4: fp_div_mant port map (clk,rst,start_mant,mant_a,mant_b,mant_div,g,r,s,shift,done_mant);
    c5: fp_div_normalize port map (exp_reg, mant_div, shift, g, r, s, exp_norm,mant_norm, zero_norm, inf_norm);
    c6: fp_pack port map (res_div, sign_reg, exp_norm, mant_norm(22 downto 0), zero_norm, inf_norm,'0');
    start_mant <= start and not busy and not (za or zb or ia or ib or na or nb);
    
    process(clk, rst)
        begin
            if rising_edge(clk) then
                if rst = '1' then
                    res <= (others => '0');
                    done <= '0';
                    busy <= '0';
                    sign_reg <= '0';
                    exp_reg <= 0;
                else 
                    done <= '0';
                    if busy = '1' then
                        if done_mant = '1' then
                            res <= res_div;
                            done <= '1';
                            busy <= '0';
                         end if;
                    elsif start = '1' then
                        if na='1' or nb='1' or (za='1' and zb='1') or (ia='1' and ib='1') then
                            res <= x"7FC00000";
                            done <= '1';
                        elsif ia = '1' or zb = '1' then
                            res <= sign_div & x"FF" & "00000000000000000000000";
                            done <= '1';
                        elsif za='1' or ib = '1' then
                            res <= sign_div & "0000000000000000000000000000000";
                            done <= '1';
                       else 
                            sign_reg <= sign_div;
                            exp_reg <= exp_div;
                            busy <= '1';
                       end if;
                    end if;
                  end if;
               end if;
           end process;

end Behavioral;
