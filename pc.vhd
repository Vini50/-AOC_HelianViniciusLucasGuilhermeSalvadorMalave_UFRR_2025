-- Registrador de Estado: Program Counter (PC)
-- Este componente armazena o endereço da instrução que está sendo executada no momento.
-- É um registrador paralelo síncrono com reset assíncrono.

library IEEE;
use IEEE.std_logic_1164.all;

ENTITY pc IS
    
    generic(n    :    integer    :=    8); -- Largura do endereço (padrão 8 bits)
    
    port(
        -- Entrada: Próximo endereço calculado (vindo do Somador ou Mux de Salto)
        data        :    in        std_logic_vector(n-1 downto 0);
        
        -- Sinais de controle global
        clk, rst    :    in        std_logic;
        
        -- Saída: Endereço atual enviado para a Memória de Instruções
        q            :    out        std_logic_vector(n-1 downto 0)
    );

END ENTITY pc;

-- Lógica de Comportamento do Registrador PC
ARCHITECTURE behavioral OF pc IS
BEGIN
    
    -- Processo sensível ao Clock e ao Reset
    process(clk, rst, data)
    begin
        -- Lógica de Reset Assíncrono (Ativo em nível baixo '0')
        -- Quando ativado, força o PC de volta para o endereço inicial do programa (00000000).
        if rst = '0' then
            q <= (others => '0');
        
        -- Lógica Síncrona: Atualização na borda de subida do Clock
        -- O registrador "carrega" o novo endereço presente na entrada 'data'.
        elsif rising_edge(clk) then
            q <= data;
        end if;
    end process;
    
END ARCHITECTURE behavioral;