-- Unidade de Extensão de Sinal (Zero Extension) 5 para 8 bits
-- Responsável por adequar o tamanho de campos da instrução ao barramento de dados do processador.
-- Comumente utilizado para converter o endereço de destino da instrução Jump (5 bits) para 8 bits.

library IEEE;
use IEEE.std_logic_1164.all;

ENTITY extensor_5x8 IS
    
    port(
        -- Entrada: Campo de 5 bits vindo diretamente da instrução (bits 4 a 0)
        entrada    :    in    std_logic_vector(4 downto 0);
        
        -- Saída: Vetor de 8 bits formatado para o barramento do Program Counter (PC)
        saida      :    out   std_logic_vector(7 downto 0)
    );
    
END ENTITY extensor_5x8;

-- Lógica de Extensão via Concatenção
ARCHITECTURE behavioral OF extensor_5x8 IS
BEGIN

    -- Realiza a extensão com zeros (Zero Extension).
    -- Utiliza o operador de concatenação '&' para adicionar 3 bits '0' à esquerda do valor original.
    -- Isso garante que o valor numérico permaneça o mesmo, mas agora com o tamanho exigido pela arquitetura.
    saida <= "000" & entrada;

END ARCHITECTURE behavioral;