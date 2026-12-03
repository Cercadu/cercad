Cercad
Plataforma de gestão de organizações em desenvolvimento, construída para explorar arquitetura de software, APIs REST, frontend moderno e comunicação entre microsserviços.

O Cercad foi pensado como uma base extensível para diferentes tipos de organizações, como igrejas, clínicas, lojas e agências. O projeto também funciona como laboratório prático de desenvolvimento full stack com Java, Spring Boot, Angular e mensageria.
Visão geral
O repositório reúne três aplicações backend e um frontend:
Aplicação	Tecnologia	Porta local	Banco de dados
Cercad API	Java 17 · Spring Boot 4.2	8080	cercad_organizacoes (MySQL) ou H2
User Microservice	Java 17 · Spring Boot 4.2	8081	cercad_usuarios (MySQL)
Email Microservice	Java 17 · Spring Boot 4.2	8082	cercad_emails (MySQL)
Frontend	Angular · TypeScript	4200 (desenvolvimento)	Consome a API REST


O RabbitMQ é a tecnologia escolhida para a comunicação assíncrona entre os microsserviços de usuários e de e-mail. A integração completa está em desenvolvimento.
Funcionalidades
Implementadas e exercitadas
- API REST para cadastro, listagem, consulta, edição e exclusão de organizações.
- Busca de organizações por nome e filtro por tipo.
- Interface Angular para gerenciamento das organizações.
- Persistência com Spring Data JPA e Hibernate.
- Configuração de banco local H2 e perfil MySQL na API principal.
- Estrutura independente dos microsserviços de usuários e e-mail, com conexões MySQL próprias.
- Entidade e repositório JPA de usuários, com identificador UUID.
Em desenvolvimento
- Fluxo completo de cadastro de usuários via API REST e regras de negócio.
- Publicação e consumo de eventos pelo RabbitMQ.
- Processamento e registro de e-mails enviados.
- Integração entre organizações e usuários.
- Autenticação, autorização, testes automatizados adicionais, Docker e implantação em nuvem.
Estado do projeto: em desenvolvimento. Recursos planejados não devem ser interpretados como funcionalidades já concluídas.

Tecnologias
- Backend: Java 17, Spring Boot 4.2, Spring Web MVC, Spring Data JPA, Hibernate, Maven.
- Frontend: Angular, TypeScript, HTML e SCSS.
- Bancos: MySQL 8 e H2.
- Mensageria: RabbitMQ / AMQP (integração em desenvolvimento; compatível com broker hospedado como CloudAMQP).
- Ferramentas: IntelliJ IDEA, MySQL Workbench e Git.
Estrutura do repositório
Cercad/
├── src/                              # API principal de organizações
├── frontend/                         # Aplicação Angular
├── microservices/
│   ├── user-microservice/            # Microsserviço de usuários
│   └── email-microservice/           # Microsserviço de e-mail
├── pom.xml                           # Maven da API principal
├── mvnw                               # Maven Wrapper (Unix)
├── mvnw.cmd                           # Maven Wrapper (Windows)
└── README.md
Cada microsserviço possui seu próprio pom.xml e seu Maven Wrapper.
Pré-requisitos
- JDK 17.
- MySQL 8 em execução, porta 3306.
- Node.js e npm compatíveis com a versão do Angular instalada no diretório frontend.
- Git.
- RabbitMQ acessível, quando for testar a integração por mensageria.
Configuração do MySQL
Crie os três bancos no MySQL:
CREATE DATABASE IF NOT EXISTS cercad_organizacoes
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS cercad_usuarios
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

CREATE DATABASE IF NOT EXISTS cercad_emails
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
Configure as propriedades locais das aplicações com seus respectivos bancos e variáveis de ambiente para as credenciais. Por exemplo:
spring.datasource.username=${DB_USER:admin}
spring.datasource.password=${DB_PASSWORD}
A configuração de estudos utiliza o usuário local admin; defina sua própria senha e não envie credenciais ao repositório.
Variáveis de ambiente
Variável	Utilização
DB_PASSWORD	Senha da conexão MySQL usada pelos serviços
RABBITMQ_URL	URL AMQP/AMQPS do broker, para os serviços que usam RabbitMQ


Para o RabbitMQ, use uma propriedade como esta no serviço correspondente:
spring.rabbitmq.addresses=${RABBITMQ_URL}
broker.queue.email.name=default.email
Nunca versionar URLs com senhas, tokens ou arquivos .env reais. As credenciais devem ser armazenadas fora do Git. A URL de um serviço CloudAMQP não é necessária para compilar a aplicação, mas será necessária para executar o fluxo de mensageria quando estiver habilitado.
Como executar no Windows (PowerShell)
Execute cada aplicação em um terminal separado. Na sessão PowerShell, defina a senha do banco para o processo que será iniciado:
$env:DB_PASSWORD = Read-Host "Senha do MySQL"
1. Cercad API — MySQL
cd C:\projetos\Cercad
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=mysql"
API local: http://localhost:8080

Organizações: GET http://localhost:8080/api/organizacoes

Para executar a API principal com a configuração H2 padrão, sem ativar o perfil MySQL:
.\mvnw.cmd spring-boot:run
2. User Microservice
cd C:\projetos\Cercad\microservices\user-microservice
$env:DB_PASSWORD = Read-Host "Senha do MySQL"
.\mvnw.cmd spring-boot:run
Serviço local: http://localhost:8081
3. Email Microservice
cd C:\projetos\Cercad\microservices\email-microservice
$env:DB_PASSWORD = Read-Host "Senha do MySQL"
# Defina RABBITMQ_URL nesta sessão quando necessário.
.\mvnw.cmd spring-boot:run
Serviço local: http://localhost:8082
4. Frontend Angular
cd C:\projetos\Cercad\frontend
npm install
npm start
Frontend local: http://localhost:4200 (caso o script start use a porta padrão).
Os comandos acima usam o caminho de desenvolvimento C:\projetos\Cercad. Ajuste-o se clonar o repositório em outra pasta. Verifique também os scripts definidos em frontend/package.json.

Arquitetura em evolução
           Frontend Angular
                  |
                 HTTP
                  |
          Cercad API (8080)
                  |
          MySQL Organizações

       User Microservice (8081)
                  |
             MySQL Usuários
                  |
          [RabbitMQ / AMQP]
                  |
       Email Microservice (8082)
                  |
              MySQL E-mails
As setas de mensageria representam a arquitetura prevista. A implementação completa do produtor, consumidor e envio de e-mails ainda está em andamento.
Próximos passos
- [ ] Finalizar endpoints e validações do cadastro de usuários.
- [ ] Publicar o evento de usuário cadastrado no RabbitMQ.
- [ ] Consumir a mensagem e implementar o fluxo de e-mail.
- [ ] Adicionar testes unitários e de integração.
- [ ] Estruturar autenticação e autorização.
- [ ] Adicionar Docker, CI e configuração de implantação.
- [ ] Evoluir a arquitetura para cenários de múltiplas organizações.
Autor
Carlos Eduardo Rocha — Desenvolvedor Full Stack.

Projeto de estudo e portfólio em evolução contínua.
