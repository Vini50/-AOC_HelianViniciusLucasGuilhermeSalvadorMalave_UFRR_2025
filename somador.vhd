-- Unidade Somadora Aritmética Genérica
-- Este componente é essencial para o cálculo de endereços de memória no processador.
-- Ele é instanciado para realizar o incremento do PC (PC + 1) e para calcular desvios (Branch).

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all; -- Biblioteca necessária para converter vetores em números (unsigned)

ENTITY somador IS
    
    generic(n    :    integer    := 8); -- Parâmetro de largura de bits (padrão 8 bits)
    
    port(
        -- Entradas do somador (Operandos A e B)
        a, b    :    in  std_logic_vector(n-1 downto 0);
        
        -- Saída do resultado da soma aritmética
        soma    :    out std_logic_vector(n-1 downto 0)
    );
    
END ENTITY somador;

-- Lógica do Somador
ARCHITECTURE behavioral OF somador IS
BEGIN
    -- Realiza a operação aritmética de adição.
    -- O processo envolve três etapas:
    -- 1. Converter os vetores (std_logic_vector) para o tipo numérico (unsigned).
    -- 2. Realizar a soma binária.
    -- 3. Converter o resultado de volta para o formato de barramento (std_logic_vector).
    soma <= std_logic_vector(unsigned(a) + unsigned(b));

END ARCHITECTURE behavioral;