library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Zamek3_tb is
end Zamek3_tb;

architecture Behavioral of Zamek3_tb is
    component Zamek3
        Port ( Clk      : in  STD_LOGIC;
               Reset    : in  STD_LOGIC;
               Key      : in  STD_LOGIC_VECTOR (7 downto 0);
               E0       : in  STD_LOGIC;
               F0       : in  STD_LOGIC;
               Key_Rdy  : in  STD_LOGIC;
               Busy     : in  STD_LOGIC;
               ASCII    : out STD_LOGIC_VECTOR (6 downto 0);
               ASCII_WE : out STD_LOGIC;
               Y        : out STD_LOGIC);
    end component;

    constant T : time := 10 ns;

    constant K1 : STD_LOGIC_VECTOR (7 downto 0) := X"1C";
    constant K2 : STD_LOGIC_VECTOR (7 downto 0) := X"42";
    constant K3 : STD_LOGIC_VECTOR (7 downto 0) := X"23";
    constant K4 : STD_LOGIC_VECTOR (7 downto 0) := X"42";

    type key_array is array (0 to 16) of STD_LOGIC_VECTOR (7 downto 0);
    constant Keys : key_array := (X"15", X"1D", K1, K2, K3, K4, X"24", X"2D",
                                  K1, K2, K3, K1, K2, K3, K4, X"2C", X"35");

    signal Clk      : STD_LOGIC := '1';
    signal Reset    : STD_LOGIC := '0';
    signal Key      : STD_LOGIC_VECTOR (7 downto 0) := X"00";
    signal E0       : STD_LOGIC := '0';
    signal F0       : STD_LOGIC := '0';
    signal Key_Rdy  : STD_LOGIC := '0';
    signal Busy     : STD_LOGIC := '0';
    signal ASCII    : STD_LOGIC_VECTOR (6 downto 0);
    signal ASCII_WE : STD_LOGIC;
    signal Y        : STD_LOGIC;
begin
    UUT: Zamek3 port map ( Clk => Clk, Reset => Reset, Key => Key, E0 => E0, F0 => F0,
                           Key_Rdy => Key_Rdy, Busy => Busy, ASCII => ASCII,
                           ASCII_WE => ASCII_WE, Y => Y );

    Clk <= not Clk after T / 2;

    Stim: process
    begin
        wait for T;
        Reset <= '1';
        wait for T;
        Reset <= '0';
        wait for T;
        for i in Keys'range loop
            Key <= Keys(i);
            F0 <= '0';
            Key_Rdy <= '1';
            wait for T;
            Key_Rdy <= '0';
            wait for 5 * T;
            F0 <= '1';
            Key_Rdy <= '1';
            wait for T;
            Key_Rdy <= '0';
            wait for 23 * T;
        end loop;
        wait;
    end process;

    BusyGen: process
    begin
        wait until rising_edge(Clk) and ASCII_WE = '1';
        Busy <= '1';
        wait for 7 * T;
        Busy <= '0';
    end process;
end Behavioral;
