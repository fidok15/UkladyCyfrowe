library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Zamek is
    Port ( Clk     : in  STD_LOGIC;
           Reset   : in  STD_LOGIC;
           Key     : in  STD_LOGIC_VECTOR (7 downto 0);
           Key_Rdy : in  STD_LOGIC;
           Y       : out STD_LOGIC);
end Zamek;

architecture Behavioral of Zamek is
    constant K1 : STD_LOGIC_VECTOR (7 downto 0) := X"1C";
    constant K2 : STD_LOGIC_VECTOR (7 downto 0) := X"42";
    constant K3 : STD_LOGIC_VECTOR (7 downto 0) := X"23";
    constant K4 : STD_LOGIC_VECTOR (7 downto 0) := X"42";

    type state_type is (S0, S1, S2, S3, S4);
    signal state, next_state : state_type := S0;
    signal F0 : STD_LOGIC := '0';
begin
    reg: process (Clk)
    begin
        if rising_edge(Clk) then
            if Reset = '1' then
                state <= S0;
                F0 <= '0';
            elsif Key_Rdy = '1' then
                if Key = X"F0" then
                    F0 <= '1';
                else
                    F0 <= '0';
                end if;
                if F0 = '1' then
                    state <= next_state;
                end if;
            end if;
        end if;
    end process;

    nxt: process (state, Key)
    begin
        next_state <= S0;
        if Key = K1 then
            next_state <= S1;
        end if;
        case state is
            when S1 => if Key = K2 then next_state <= S2; end if;
            when S2 => if Key = K3 then next_state <= S3; end if;
            when S3 => if Key = K4 then next_state <= S4; end if;
            when others => null;
        end case;
    end process;

    outp: process (state)
    begin
        if state = S4 then
            Y <= '1';
        else
            Y <= '0';
        end if;
    end process;
end Behavioral;
