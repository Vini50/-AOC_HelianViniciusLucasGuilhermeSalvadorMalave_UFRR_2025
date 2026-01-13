-- Unidade de Extensão de Sinal (Zero Extension) 3 para 8 bits
-- Responsável por adequar valores imediatos de 3 bits (contidos na instrução) ao barramento de 8 bits da ULA.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY extensor_3x8 IS
    PORT(
        -- Entrada: Campo imediato de 3 bits extraído da instrução (ex: constantes para somas)
        A : IN STD_LOGIC_VECTOR(2 DOWNTO 0);
        
        -- Saída: Valor estendido para 8 bits compatível com os demais barramentos
        S : OUT STD_LOGIC_VECTOR(7 DOWNTO 0)
    );
END extensor_3x8;

-- Lógica de Comportamento: Mapeamento bit a bit
ARCHITECTURE BEHAVIOR OF extensor_3x8 IS
BEGIN
    -- Realiza a extensão preenchendo os 5 bits mais significativos (MSB) com zero.
    -- Isso garante que o valor numérico original seja preservado na nova largura de 8 bits.
    S(7) <= '0';
    S(6) <= '0';
    S(5) <= '0';
    S(4) <= '0';
    S(3) <= '0';
    
    -- Mapeia os 3 bits de entrada para as posições menos significativas (LSB) da saída
    S(2) <= A(2);
    S(1) <= A(1);
    S(0) <= A(0);
END BEHAVIOR;