----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.12.2026 17:52:14
-- Design Name: 
-- Module Name: RCA10 - Behavioral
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


entity RCA10 is
  port(
     A: in std_logic_vector(9 downto 0);
     B: in std_logic_vector(9 downto 0);
     Cin: in std_logic;
     S: out std_logic_vector(9 downto 0)
      );
end RCA10;

architecture Behavioral of RCA10 is
signal C: std_logic_vector(10 downto 0);

begin
C(0) <= Cin;

gen_rca: for i in 0 to 9 generate
   S(i) <= A(i) xor B(i) xor C(i);
   C(i+1) <= (A(i) and B(i)) or (C(i) and (A(i) xor B(i)));
   end generate;

end Behavioral;
