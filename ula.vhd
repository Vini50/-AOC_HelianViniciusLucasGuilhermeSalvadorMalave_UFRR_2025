-- Unidade Lógica e Aritmética (ULA) com operações de Soma e Subtração
library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all; -- Biblioteca necessária para operações aritméticas (unsigned)

ENTITY ula IS
    generic(n    :    integer    := 8); -- Largura de dados parametrizável (padrão 8 bits)
    
    port(
        -- Entradas de dados (Operandos A e B)
        a, b    :    in        std_logic_vector(n-1 downto 0);
        -- Sinal de seleção de operação: '0' para SOMA, '1' para SUBTRAÇÃO
        op      :    in     std_logic;
        -- Saída do resultado do cálculo
        result  :    out    std_logic_vector(n-1 downto 0);
        -- Flag de Zero: ativada quando o resultado é igual a zero
        zero    :    out    std_logic
    );
    
END ENTITY ula;

ARCHITECTURE behavioral OF ula IS
    -- Sinais temporários para manipulação de tipos
    signal a_temp, b_temp:    std_logic_vector(n-1 downto 0);
    signal result_temp    :    unsigned(n-1 downto 0); -- Tipo unsigned permite cálculos matemáticos
BEGIN
    
    -- Atribuição dos operandos de entrada
    a_temp <= a;
    b_temp <= b;
    
    -- Conversão do resultado interno (unsigned) de volta para o barramento de saída (std_logic_vector)
    result <= std_logic_vector(result_temp);
    
    -- Processo responsável pela execução do cálculo aritmético
    calcula: process(a_temp, b_temp, op)
    begin
        -- Lógica de seleção de operação baseada no sinal 'op'
        if op = '0' then
            -- Realiza a SOMA: converte vetores para unsigned para processar o cálculo
            result_temp <= unsigned(a_temp) + unsigned(b_temp);
        elsif op = '1' then 
            -- Realiza a SUBTRAÇÃO: converte vetores para unsigned para processar o cálculo
            result_temp <= unsigned(a_temp) - unsigned(b_temp);
        end if;
        
    end process calcula;
    
    -- Processo responsável por monitorar o resultado e gerar a Flag Zero
    process(result_temp)
    begin
        -- Compara o resultado com o valor nulo
        if result_temp = 0 then
            zero <= '1'; -- Ativa a flag se o resultado for zero
        else
            zero <= '0'; -- Mantém a flag desativada caso contrário
        end if;
        
    end process;
    
END ARCHITECTURE behavioral;