-- Unidade Seletora de Dados: Multiplexador 2 para 1
-- Este componente atua como uma "chave eletrônica", selecionando qual dado de entrada deve ser enviado para a saída.
-- É utilizado no processador para decidir entre dados de registradores, imediatos ou resultados de memória.

library IEEE;
use IEEE.std_logic_1164.all;

ENTITY mux_2x1 IS
    
    generic( n : integer := 8); -- Define a largura dos barramentos de dados (padrão 8 bits)
    
    port(
        -- Entradas de dados (Caminhos de dados A e B)
        a, b : in    std_logic_vector(n-1 downto 0);
        
        -- Sinal de Seleção: Controlado pela Unidade de Controle ou lógica de desvio
        -- '0' seleciona a entrada A | '1' seleciona a entrada B
        sel  : in    std_logic;
        
        -- Saída do barramento selecionado
        f    : out   std_logic_vector(n-1 downto 0)    
    );

END ENTITY mux_2x1;

-- Lógica Combinacional do Multiplexador
ARCHITECTURE behavioral OF mux_2x1 IS
BEGIN

    -- Processo que monitora as entradas e o sinal de seleção
    process(sel, a, b)
    begin
        -- Lógica de decisão baseada no sinal de controle 'sel'
        if sel = '0' then
            -- Quando sel = '0', a saída 'f' recebe o valor presente na entrada 'a'
            f <= a;
        elsif sel = '1' then
            -- Quando sel = '1', a saída 'f' recebe o valor presente na entrada 'b'
            f <= b;
        end if;
    end process;

END ARCHITECTURE behavioral;