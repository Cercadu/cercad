-- Cercad: 50 organizacoes ficticias para demonstracao.
-- A carga ocorre somente se ainda nao existir o marcador organizacoes-v1.
-- Ao reiniciar ou excluir registros, os exemplos NAO serao recriados.

-- 01 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia São José', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 02 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia Nossa Senhora Aparecida', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 03 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia Sagrado Coração de Jesus', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 04 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia São Pedro', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 05 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia Santa Rita', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 06 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia São Francisco de Assis', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 07 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia Nossa Senhora de Fátima', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 08 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Paróquia Santo Antônio', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 09 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Comunidade São Miguel Arcanjo', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 10 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Comunidade Santa Teresinha', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 11 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Comunidade Divino Espírito Santo', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 12 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Comunidade Nossa Senhora das Graças', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 13 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Capela São Bento', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 14 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Capela Santa Luzia', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 15 - IGREJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Comunidade São João Batista', 'IGREJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 16 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica São Lucas', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 17 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Bem Viver', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 18 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Vida Plena', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 19 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Saúde Integral', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 20 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Horizonte', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 21 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Vida Nova', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 22 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Esperança', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 23 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Cuidar', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 24 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Novo Dia', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 25 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Família', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 26 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Sorriso', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 27 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Equilíbrio', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 28 - CLINICA
INSERT INTO organizacao (nome, tipo)
SELECT 'Clínica Boa Saúde', 'CLINICA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 29 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Central', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 30 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Ponto Certo', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 31 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Estação', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 32 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Novo Lar', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 33 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Casa & Cia', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 34 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Bom Preço', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 35 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Ideal', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 36 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Vitrine', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 37 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Estilo', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 38 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Conexão', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 39 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Primavera', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 40 - LOJA
INSERT INTO organizacao (nome, tipo)
SELECT 'Loja Horizonte', 'LOJA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 41 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Criativa', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 42 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Horizonte Digital', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 43 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Ideia Nova', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 44 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Prisma', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 45 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Ponto Alto', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 46 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Estúdio Web', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 47 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Impulso', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 48 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Conecta', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 49 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Nova Era', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- 50 - AGENCIA
INSERT INTO organizacao (nome, tipo)
SELECT 'Agência Pixel', 'AGENCIA'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');

-- Marcar a carga como concluida (apos inserir os exemplos).
INSERT INTO cercad_seed_control (chave)
SELECT 'organizacoes-v1'
WHERE NOT EXISTS (SELECT 1 FROM cercad_seed_control WHERE chave = 'organizacoes-v1');
