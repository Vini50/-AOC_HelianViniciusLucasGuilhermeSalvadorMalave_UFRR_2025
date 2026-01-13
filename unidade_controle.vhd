-- Unidade de Controle Central do Processador
-- Responsável por decodificar o OpCode e gerar os sinais de controle para o Datapath
library IEEE;
use IEEE.std_logic_1164.all;

ENTITY unidade_controle IS
    
    port(
        -- Entrada: Código de operação (3 bits mais significativos da instrução)
        opCode      :    in    std_logic_vector(2 downto 0);
        
        -- Sinais de Controle de Fluxo
        Jump        :    out    std_logic; -- Ativa salto incondicional para o endereço imediato
        Branch      :    out    std_logic; -- Habilita a lógica de desvio condicional (BEQ)
        
        -- Sinais de Controle da Memória de Dados
        MemRead     :    out    std_logic; -- Habilita a leitura na memória RAM
        MemtoReg    :    out    std_logic; -- Mux: Seleciona dado da Memória (1) ou da ULA (0) para o registrador
        MemWrite    :    out    std_logic; -- Habilita a escrita na memória RAM
        
        -- Sinais de Controle da ULA
        ALUOp       :    out    std_logic; -- Define a operação: '0' para Soma, '1' para Subtração
        ALUSrc      :    out    std_logic; -- Mux: Seleciona Reg2 (0) ou valor Imediato (1) para a ULA
        
        -- Sinal de Controle do Banco de Registradores
        RegWrite    :    out    std_logic  -- Habilita a gravação de dados no registrador de destino
    );
    
END ENTITY unidade_controle;

-- Lógica Combinacional da Unidade de Controle
ARCHITECTURE behavioral OF unidade_controle IS
BEGIN
    
    -- Processo de Decodificação: Define o estado das "chaves" do hardware baseado na instrução
    enviar_sinais: process(opCode)
    begin
    
        case opCode is
            -- Instrução ADD (Soma): R[rd] <- R[rs] + R[rt]
            when "000" => 
                Jump         <= '0';
                Branch       <= '0';
                MemRead      <= '0';
                MemtoReg     <= '0';
                ALUOp        <= '0'; -- Operação de Adição
                MemWrite     <= '0';
                ALUSrc       <= '0'; -- Usa dado do Registrador 2
                RegWrite     <= '1'; -- Autoriza gravação no banco de registradores

            -- Instrução SUB (Subtração): R[rd] <- R[rs] - R[rt]
            when "001" => 
                Jump         <= '0';
                Branch       <= '0';
                MemRead      <= '0';
                MemtoReg     <= '0';
                ALUOp        <= '1'; -- Operação de Subtração
                MemWrite     <= '0';
                ALUSrc       <= '0';
                RegWrite     <= '1';

            -- Instrução LW (Load Word): Carrega dado da memória para o registrador
            when "010" => 
                Jump         <= '0';
                Branch       <= '0';
                MemRead      <= '1'; -- Ativa leitura da RAM
                MemtoReg     <= '1'; -- Direciona dado da memória para o banco de registradores
                ALUOp        <= '0'; -- ULA calcula o endereço (base + offset)
                MemWrite     <= '0';
                ALUSrc       <= '1'; -- Usa o valor imediato para calcular o endereço
                RegWrite     <= '1';

            -- Instrução SW (Store Word): Grava dado do registrador na memória
            when "011" => 
                Jump         <= '0';
                Branch       <= '0';
                MemRead      <= '0';
                MemtoReg     <= '0';
                ALUOp        <= '0'; -- ULA calcula o endereço de destino
                MemWrite     <= '1'; -- Ativa escrita na RAM
                ALUSrc       <= '1'; -- Usa o valor imediato para o offset
                RegWrite     <= '0'; -- Não altera o banco de registradores

            -- Instrução BEQ (Branch on Equal): Desvia se R[rs] == R[rt]
            when "100" => 
                Jump         <= '0';
                Branch       <= '1'; -- Habilita sinal de desvio condicional
                MemRead      <= '0';
                MemtoReg     <= '0';
                ALUOp        <= '1'; -- ULA subtrai para comparar igualdade
                MemWrite     <= '0';
                ALUSrc       <= '0'; -- Compara dois registradores
                RegWrite     <= '0';

            -- Instrução JUMP: Salto incondicional para o endereço alvo
            when "101" => 
                Jump         <= '1'; -- Força a troca do PC pelo endereço imediato
                Branch       <= '0';
                MemRead      <= '0';
                MemtoReg     <= '0';
                ALUOp        <= '0';
                MemWrite     <= '0';
                ALUSrc       <= '0';
                RegWrite     <= '0';

            -- Estado de Segurança (Default): Evita comportamentos imprevisíveis
            when others => 
                Jump         <= 'X';
                Branch       <= 'X';
                MemRead      <= 'X';
                MemtoReg     <= 'X';
                ALUOp        <= 'X';
                MemWrite     <= 'X';
                ALUSrc       <= 'X';
                RegWrite     <= 'X';    
        
        end case;
    
    end process enviar_sinais;
    
END ARCHITECTURE behavioral;