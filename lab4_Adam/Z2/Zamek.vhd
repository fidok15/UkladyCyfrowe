library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity Zamek is
    Generic ( T_OPEN : integer := 100000000 );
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

    type state_type is (S0, S1, S2, S3, S4, S5, S6, S7, S8, S9, S10, S11, S12, E1, E2);
    signal state, next_state : state_type := S0;
    signal Cnt : integer range 0 to T_OPEN := 0;
begin
    process1: process (Clk)
    begin
        if rising_edge(Clk) then
            if Reset = '1' then
                state <= S0;
            else
                state <= next_state;
            end if;
        end if;
    end process process1;

    process2: process (state, Key, Key_Rdy, Cnt)
    begin
        next_state <= state;
        if state = S12 and Cnt = T_OPEN - 1 then
            next_state <= S0;
        end if;
        if Key_Rdy = '1' then
            case state is
                when S0 =>
                    if Key = K1 then
                        next_state <= S1;
                    elsif Key = X"F0" then
                        next_state <= E2;
                    else
                        next_state <= E1;
                    end if;
                when S1 =>
                    if Key = X"F0" then
                        next_state <= S2;
                    else
                        next_state <= E1;
                    end if;
                when S2 =>
                    if Key = K1 then
                        next_state <= S3;
                    else
                        next_state <= E1;
                    end if;
                when S3 =>
                    if Key = K2 then
                        next_state <= S4;
                    elsif Key = K1 then
                        next_state <= S1;
                    elsif Key = X"F0" then
                        next_state <= E2;
                    else
                        next_state <= E1;
                    end if;
                when S4 =>
                    if Key = X"F0" then
                        next_state <= S5;
                    else
                        next_state <= E1;
                    end if;
                when S5 =>
                    if Key = K2 then
                        next_state <= S6;
                    else
                        next_state <= E1;
                    end if;
                when S6 =>
                    if Key = K3 then
                        next_state <= S7;
                    elsif Key = K1 then
                        next_state <= S1;
                    elsif Key = X"F0" then
                        next_state <= E2;
                    else
                        next_state <= E1;
                    end if;
                when S7 =>
                    if Key = X"F0" then
                        next_state <= S8;
                    else
                        next_state <= E1;
                    end if;
                when S8 =>
                    if Key = K3 then
                        next_state <= S9;
                    else
                        next_state <= E1;
                    end if;
                when S9 =>
                    if Key = K4 then
                        next_state <= S10;
                    elsif Key = K1 then
                        next_state <= S1;
                    elsif Key = X"F0" then
                        next_state <= E2;
                    else
                        next_state <= E1;
                    end if;
                when S10 =>
                    if Key = X"F0" then
                        next_state <= S11;
                    else
                        next_state <= E1;
                    end if;
                when S11 =>
                    if Key = K4 then
                        next_state <= S12;
                    else
                        next_state <= E1;
                    end if;
                when S12 =>
                    if Key = K1 then
                        next_state <= S1;
                    elsif Key = X"F0" then
                        next_state <= E2;
                    else
                        next_state <= E1;
                    end if;
                when E1 =>
                    if Key = X"F0" then
                        next_state <= E2;
                    else
                        next_state <= E1;
                    end if;
                when E2 =>
                    next_state <= S0;
            end case;
        end if;
    end process process2;

    process3: process (state)
    begin
        if state = S12 then
            Y <= '1';
        else
            Y <= '0';
        end if;
    end process process3;

    process4: process (Clk)
    begin
        if rising_edge(Clk) then
            if state = S12 then
                Cnt <= Cnt + 1;
            else
                Cnt <= 0;
            end if;
        end if;
    end process process4;
end Behavioral;
