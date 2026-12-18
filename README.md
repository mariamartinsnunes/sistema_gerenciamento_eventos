<div align="center">

# 📅 SG-Eventos

**Sistema web para gerenciamento de eventos, participantes, categorias e usuários, desenvolvido em Java Web (JSP/Servlets) com arquitetura MVC e banco de dados MySQL.**

![Java](https://img.shields.io/badge/Java-ED8B00?style=for-the-badge&logo=openjdk&logoColor=white)
![JSP](https://img.shields.io/badge/JSP_%2F_Servlets-007396?style=for-the-badge&logo=java&logoColor=white)
![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Apache Tomcat](https://img.shields.io/badge/Apache_Ant-A81C7D?style=for-the-badge&logo=apache-ant&logoColor=white)
![Gson](https://img.shields.io/badge/Gson-2.13.2-4285F4?style=for-the-badge&logo=google&logoColor=white)

</div>

---

## 📌 Sobre o Projeto

O **SG-Eventos** foi desenvolvido na disciplina de **Desenvolvimento de Software para Web 1** (4º período de Análise e Desenvolvimento de Sistemas — **IFSP**). O sistema permite o controle completo de eventos, participantes, categorias e usuários, com autenticação e autorização baseadas em perfis de acesso.

A aplicação segue o padrão arquitetural **MVC (Model-View-Controller)** com **Front Controller**, camada de persistência utilizando o padrão **DAO (Data Access Object)**, configuração centralizada via XML e registro de exceções.

---

## ✨ Funcionalidades

### 🌐 Autenticação e Controle de Acesso
- **Login de usuários** (`login.jsp`) com armazenamento de senha utilizando **hash** (`Hash.java`).
- **Filtros de autorização (`FiltroApp` e `FiltroAdm`):** restringem o acesso às páginas internas e à área administrativa conforme o nível de permissão do usuário autenticado.
- **Inicialização de contexto (`OuvinteContexto`):** carrega as configurações da aplicação (`app-config.xml`) ao iniciar o servidor.

### 👤 Módulo da Aplicação (`/home/app`)
- **Eventos:** cadastro, edição, listagem e gerenciamento de eventos (`evento.jsp`, `evento_form.jsp`).
- **Participantes:** cadastro, edição e listagem de participantes (`participante.jsp`, `participante_form.jsp`).
- **Navegação modular:** menu lateral e barra de navegação reutilizáveis (`menu.jsp`, `navbar.jsp`, `modulos.jsp`).

### 🔐 Módulo Administrativo (`/home/app/adm`)
- **Categorias:** CRUD completo de categorias de eventos (`categoria.jsp`, `categoria_form.jsp`).
- **Usuários:** gerenciamento de contas e permissões de acesso (`usuario.jsp`, `usuario_form.jsp`).

---

## 🗄️ Banco de Dados

O modelo relacional está disponível na pasta `bd/`:
- **`sg_eventos.sql`**: script SQL para criação e inicialização do banco de dados no MySQL.
- **`sg_eventos_esquema.mwb`**: modelo editável para o MySQL Workbench.
- **`diagrama_sge.png`**: diagrama entidade-relacionamento do sistema.

---

## 📂 Estrutura do Projeto

```text
sg-eventos/
├── bd/                         # Scripts, modelo Workbench e diagrama do banco
│   ├── diagrama_sge.png
│   ├── sg_eventos.sql
│   └── sg_eventos_esquema.mwb
├── src/
│   └── java/
│       ├── controller/         # FrontController, filtros de acesso e listener
│       │   ├── FiltroAdm.java
│       │   ├── FiltroApp.java
│       │   ├── FrontController.java
│       │   └── OuvinteContexto.java
│       ├── framework/          # Infraestrutura reutilizável
│       │   ├── config/         # AppConfig.java e app-config.xml
│       │   ├── dao/            # DataAccessObject e DataBaseConnections
│       │   ├── log/            # ExceptionLogTrack
│       │   └── util/           # Hash.java
│       ├── hash/               # CrackersList.java
│       └── model/              # Entidades e DAOs (Categoria, Evento, Participante, Usuario)
├── web/
│   ├── css/                    # Estilos (style.css)
│   ├── imagens/                # Ícones e recursos visuais
│   ├── home/
│   │   ├── login.jsp
│   │   └── app/                # Views da aplicação (eventos, participantes, menu)
│   │       └── adm/            # Views administrativas (categorias, usuários)
│   ├── META-INF/
│   │   └── context.xml
│   ├── WEB-INF/
│   │   └── web.xml
│   └── index.html
├── build.xml                   # Script de build (Apache Ant / NetBeans)
└── nbproject/                  # Configurações do projeto NetBeans
```

---

## 🛠️ Tecnologias Utilizadas

- **Back-end:** Java (Servlets, Filters, Listeners), JSP
- **Arquitetura:** MVC, Front Controller, DAO
- **Banco de Dados:** MySQL (`mysql-connector-j-9.4.0.jar`)
- **Bibliotecas:** Gson (`gson-2.13.2.jar`)
- **Build & IDE:** Apache Ant, NetBeans (deploy em servidor de aplicação como Apache Tomcat)
- **Front-end:** HTML5, CSS3

---

## 🚀 Como Executar

1. **Banco de dados:**
   - Abra o **MySQL Workbench** (ou cliente MySQL de sua preferência) e execute o script `bd/sg_eventos.sql`.
   - Verifique e ajuste as credenciais de conexão em `src/java/framework/config/app-config.xml` (ou `DataBaseConnections.java`).
2. **Servidor e IDE:**
   - Abra o projeto no **Apache NetBeans**.
   - Certifique-se de que um servidor **Apache Tomcat** esteja configurado no ambiente.
   - Limpe, compile e execute o projeto (`F6` / *Run Project*).
   - O arquivo de build final gerado é `dist/sg-eventos.war`.

---

## 👩‍💻 Desenvolvimento

- **Maria Luiza Martins Nunes** · [GitHub](https://github.com/mariamartinsnunes)

---

<div align="center">
  Desenvolvido para a disciplina de Desenvolvimento de Software para Web 1 · IFSP Araraquara
</div>
