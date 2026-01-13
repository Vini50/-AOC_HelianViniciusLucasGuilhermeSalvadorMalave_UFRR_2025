-- Memória de Instruções (ROM do Processador)
-- Este componente armazena o código binário do programa a ser executado.
-- Segue a Arquitetura Harvard, possuindo um barramento exclusivo para instruções.

library IEEE;
use IEEE.std_logic_1164.all;
use IEEE.numeric_std.all; -- Necessário para converter o endereço (vetor) em índice de matriz (inteiro)

ENTITY memoria_instrucao IS
    generic(n    :    integer    :=    8); -- Largura de endereços e dados (8 bits)
    
    port(
            -- Entrada: Endereço vindo do Program Counter (PC)
            endereco    :    in    std_logic_vector(n-1 downto 0);
            
            -- Saída: Código binário da instrução para a Unidade de Controle e Datapath
            instrucao   :    out   std_logic_vector(n-1 downto 0)
    );

END ENTITY memoria_instrucao;

-- Lógica de Armazenamento e Busca
ARCHITECTURE behavioral OF memoria_instrucao IS
    -- Definição de um tipo Array para representar a tabela de memória (Lookup Table)
    type instrucoes is array (0 to 2**n-1) of std_logic_vector(n-1 downto 0);
    
    -- Inicialização da memória com o programa em binário.
    -- Cada linha representa uma posição de memória (Endereço 0, 1, 2...)
    signal    memoria    : instrucoes := (    
        "01000001", -- Endereço 0: lw $s0, 1($s0)  -> Carrega RAM[1] no Reg[0]
        "01011011", -- Endereço 1: lw $s3, 3($s3)  -> Carrega RAM[3] no Reg[3]
                                                 
        "00010110", -- Endereço 2: add $s2, $s2, $s3 -> Soma Reg[2] + Reg[3]
        "10010011", -- Endereço 3: beq $s2, $s0, FIM -> Desvia se Reg[2] == Reg[0]
        "00011100", -- Endereço 4: add $s3, $s3, $s2 -> Soma Reg[3] + Reg[2]
        "10011001", -- Endereço 5: beq $s3, $s0, FIM -> Desvia se Reg[3] == Reg[0]
                                            
        "10100010", -- Endereço 6: jump 2            -> Salto incondicional para endereço 2
        "01111000", -- Endereço 7: sw $s3, 0($s3)  -> Salva Reg[3] na RAM
                                                 
        others => (others => '1') -- Preenchimento para endereços não utilizados (Nop/Inválido)
    );
BEGIN

    -- Processo de Busca (Fetch): Assíncrono
    -- Sempre que o PC altera o 'endereco', a memória disponibiliza a nova 'instrucao'
    busca: process (endereco)
    begin
        -- Converte o vetor de endereço para inteiro para acessar a posição correta no Array
        instrucao <= memoria(to_integer(unsigned(endereco)));
    end process busca;
    
END ARCHITECTURE behavioral;