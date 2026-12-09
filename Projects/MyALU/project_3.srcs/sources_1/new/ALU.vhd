----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 09.12.2026 18:15:22
-- Design Name: 
-- Module Name: ALU - Behavioral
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


entity ALU is
port(
    clk: in std_logic;
    clr: in std_logic;
    A : in std_logic_vector(7 downto 0);
    B: in std_logic_vector(7 downto 0);
    C: in std_logic_vector(1 downto 0);
    Y: out std_logic_vector(9 downto 0)
    );
end ALU;

architecture MyALU of ALU is

component RCA10
port(
     A: in std_logic_vector(9 downto 0);
     B: in std_logic_vector(9 downto 0);
     Cin: in std_logic;
     S: out std_logic_vector(9 downto 0)
      );
end component;

---registri di ingresso
signal reg_A : std_logic_vector(7 downto 0) :=(others=>'0');
signal reg_B : std_logic_vector(7 downto 0) :=(others=>'0');
signal reg_C:  std_logic_vector(1 downto 0) :=(others=>'0');

---segnali per la selezione di 2A o A
signal dueA : std_logic_vector(8 downto 0);
signal sel_A: std_logic_vector(8 downto 0);
signal op1 :  std_logic_vector(9 downto 0);

---seganali per l'estensione e la selezione di +B o -B
signal B_ext: std_logic_vector(9 downto 0);
signal op2  : std_logic_vector(9 downto 0);

---risultato somma
signal sum: std_logic_vector(9 downto 0);

begin
---registri di ingresso(sincroni con clear alto)
process(clk)
begin
  if rising_edge(clk) then
      if clr = '1' then
         reg_A <= (others => '0');
         reg_B <= (others => '0');
         reg_C <= (others => '0');
      else
        reg_A <= A;
        reg_B <= B;
        reg_C <= C;
      end if;
    end if;
  end process;

---calcolo 2A su 9 bit, selezione tramite C(1) ed estensione a 10 bit
dueA <= reg_A & '0';
sel_A <=(reg_A(7) & reg_A) when reg_C(1)='0' else dueA;
op1 <= sel_A(8) & sel_A;

---estensione del segno di B a 10bit e negazione condizionata tramite C(0)
B_ext <= reg_B(7) & reg_B(7) & reg_B;
op2 <= B_ext when reg_C(0) = '0' else not(B_ext);

---RCA a 10 bit
ADD: RCA10 Port Map(op1, op2, Reg_C(0), sum);

---registro di uscita(sincrono con clear alto)
process(clk)
begin
  if rising_edge(clk) then
     if clr = '1' then
        Y <= (others => '0');
     else
        Y<=sum;
     end if;
   end if;
 end process;
     
end MyALU;
