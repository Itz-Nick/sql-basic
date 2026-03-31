create database demo;
use demo;

CREATE TABLE produtos_vendidos (
    id INT PRIMARY KEY AUTO_INCREMENT,
    produto VARCHAR(50),
    categoria VARCHAR(30),
    preco_unitario DECIMAL(10,2),
    quantidade INT,
    desconto DECIMAL(5,2),  -- porcentagem
    ano INT
);

CREATE TABLE pessoa(
id int auto_increment primary key,
nome text not null,
sobrenome text not null,
idade int not null,
empresa text not null
);

create table usuario (
id INT auto_increment not null primary key,
nome VARCHAR(40) not null
);

create table livro (
id INT auto_increment not null primary key,
titulo VARCHAR(80) not null,
autor VARCHAR(80) not null,
categoria VARCHAR(20) not null
);

CREATE TABLE emprestimo (
    id INT AUTO_INCREMENT NOT NULL PRIMARY KEY,
    livro INT NOT NULL,
    usuario INT NOT NULL,
    dataDevolucao DATE NOT NULL,
    FOREIGN KEY (livro) REFERENCES livro(id),
    FOREIGN KEY (usuario) REFERENCES usuario(id)
);


create table devolucao(
	id INT auto_increment not null primary key,
	emprestimo INT not null,
	data DATE not null,
	foreign key (emprestimo) references emprestimo(id)
);

create table curso(
	id int auto_increment primary key,
	curso text not null,
	coordenador text
);


create table aluno(
	id int auto_increment primary key,
	nome text not null,
	email text not null,
	data_cadastro date default(CURRENT_DATE()),
	curso int not null,
	foreign key (curso) references curso(id)
);

INSERT INTO curso (curso, coordenador) VALUES
('Ciência da Computação', 'Ana Martins'),
('Engenharia de Software', 'Carlos Lima'),
('Sistemas de Informação', 'Mariana Rocha'),
('Redes de Computadores', 'José Almeida'),
('Análise e Desenvolvimento de Sistemas', 'Fernanda Souza'),
('Engenharia Elétrica', 'Paulo Henrique'),
('Matemática Aplicada', 'Renata Carvalho'),
('Física', 'Roberto Silva'),
('Química', 'Juliana Oliveira'),
('Biologia', 'Ricardo Ferreira'),
('Administração', 'Cláudia Gomes'),
('Contabilidade', 'Eduardo Santos'),
('Direito', 'Marcelo Costa'),
('Arquitetura', 'Patrícia Menezes'),
('Medicina', 'André Castro'),
('Enfermagem', 'Sônia Farias'),
('Psicologia', 'Thiago Nogueira'),
('Pedagogia', 'Luciana Barros'),
('História', 'Felipe Duarte'),
('Geografia', 'Beatriz Ribeiro');

INSERT INTO aluno (nome, email, curso) VALUES
('Lucas Almeida', 'lucas.almeida@example.com', 3),
('Mariana Santos', 'mariana.santos@example.com', 1),
('João Pedro Costa', 'joao.costa@example.com', 7),
('Fernanda Oliveira', 'fernanda.oliveira@example.com', 12),
('Ricardo Lima', 'ricardo.lima@example.com', 5),
('Juliana Rocha', 'juliana.rocha@example.com', 18),
('Gabriel Ferreira', 'gabriel.ferreira@example.com', 2),
('Ana Clara Mendes', 'ana.mendes@example.com', 9),
('Felipe Duarte', 'felipe.duarte@example.com', 14),
('Patrícia Gomes', 'patricia.gomes@example.com', 6),
('André Nogueira', 'andre.nogueira@example.com', 11),
('Carolina Martins', 'carolina.martins@example.com', 20),
('Thiago Ribeiro', 'thiago.ribeiro@example.com', 4),
('Bruna Azevedo', 'bruna.azevedo@example.com', 10),
('Rodrigo Silva', 'rodrigo.silva@example.com', 15),
('Beatriz Farias', 'beatriz.farias@example.com', 8),
('Matheus Barros', 'matheus.barros@example.com', 13),
('Camila Souza', 'camila.souza@example.com', 19),
('Gustavo Araújo', 'gustavo.araujo@example.com', 16),
('Letícia Castro', 'leticia.castro@example.com', 17),
('Rafael Moreira', 'rafael.moreira@example.com', 3),
('Isabela Cardoso', 'isabela.cardoso@example.com', 1),
('Pedro Henrique Lopes', 'pedro.lopes@example.com', 7),
('Sofia Fernandes', 'sofia.fernandes@example.com', 12),
('Daniel Carvalho', 'daniel.carvalho@example.com', 5),
('Laura Pires', 'laura.pires@example.com', 18),
('Marcelo Teixeira', 'marcelo.teixeira@example.com', 2),
('Gabriela Cunha', 'gabriela.cunha@example.com', 9),
('Vinícius Correia', 'vinicius.correia@example.com', 14),
('Tatiane Freitas', 'tatiane.freitas@example.com', 6),
('Diego Batista', 'diego.batista@example.com', 11),
('Luana Vieira', 'luana.vieira@example.com', 20),
('Henrique Monteiro', 'henrique.monteiro@example.com', 4),
('Débora Rezende', 'debora.rezende@example.com', 10),
('Murilo Cardoso', 'murilo.cardoso@example.com', 15),
('Elaine Santana', 'elaine.santana@example.com', 8),
('Alexandre Duarte', 'alexandre.duarte@example.com', 13),
('Natália Campos', 'natalia.campos@example.com', 19),
('César Pinto', 'cesar.pinto@example.com', 16),
('Roberta Moura', 'roberta.moura@example.com', 17),
('Igor Barbosa', 'igor.barbosa@example.com', 3),
('Larissa Prado', 'larissa.prado@example.com', 1),
('Eduardo Assis', 'eduardo.assis@example.com', 7),
('Priscila Tavares', 'priscila.tavares@example.com', 12),
('Maurício Fonseca', 'mauricio.fonseca@example.com', 5),
('Clarissa Dias', 'clarissa.dias@example.com', 18),
('Otávio Nunes', 'otavio.nunes@example.com', 2),
('Michele Antunes', 'michele.antunes@example.com', 9),
('Leonardo Queiroz', 'leonardo.queiroz@example.com', 14),
('Renata Peixoto', 'renata.peixoto@example.com', 6),
('Cristiano Ramos', 'cristiano.ramos@example.com', 11),
('Simone Guedes', 'simone.guedes@example.com', 20),
('Fábio Maciel', 'fabio.maciel@example.com', 4),
('Cláudia Navarro', 'claudia.navarro@example.com', 10),
('Antônio Xavier', 'antonio.xavier@example.com', 15),
('Vanessa Moraes', 'vanessa.moraes@example.com', 8),
('Júlio Cordeiro', 'julio.cordeiro@example.com', 13),
('Paula Silveira', 'paula.silveira@example.com', 19),
('Douglas Ribeiro', 'douglas.ribeiro@example.com', 16),
('Evelyn Bastos', 'evelyn.bastos@example.com', 17);

INSERT INTO produtos_vendidos (produto, categoria, preco_unitario, quantidade, desconto, ano) VALUES
('Caneta Azul', 'Papelaria', 2.50, 100, 0.00, 2023),
('Caderno A4', 'Papelaria', 15.90, 40, 5.00, 2022),
('Mochila Escolar', 'Acessórios', 120.00, 10, 10.00, 2024),
('Laptop', 'Eletrônicos', 3500.00, 5, 15.00, 2023),
('Mouse Óptico', 'Eletrônicos', 50.00, 20, 0.00, 2024),
('Teclado Mecânico', 'Eletrônicos', 300.00, 8, 12.00, 2024),
('Cadeira Gamer', 'Móveis', 900.00, 3, 20.00, 2022),
('Mesa Escritório', 'Móveis', 600.00, 4, 10.00, 2023),
('Luminária LED', 'Iluminação', 85.00, 15, 0.00, 2023),
('Smartphone', 'Eletrônicos', 2800.00, 7, 5.00, 2024),
('Tablet 10"', 'Eletrônicos', 1800.00, 6, 0.00, 2024),
('Fone Bluetooth', 'Eletrônicos', 350.00, 18, 7.50, 2023),
('Webcam HD', 'Eletrônicos', 200.00, 12, 10.00, 2022),
('Impressora Laser', 'Eletrônicos', 900.00, 4, 20.00, 2022),
('Monitor 24"', 'Eletrônicos', 1100.00, 5, 15.00, 2023),
('Pen Drive 64GB', 'Eletrônicos', 75.00, 30, 0.00, 2024),
('HD Externo 1TB', 'Eletrônicos', 420.00, 9, 10.00, 2024),
('Suporte Monitor', 'Acessórios', 120.00, 11, 0.00, 2022),
('Papel Sulfite A4', 'Papelaria', 25.00, 50, 5.00, 2023),
('Estabilizador', 'Eletrônicos', 300.00, 6, 10.00, 2024),
('Scanner', 'Eletrônicos', 850.00, 3, 0.00, 2023),
('Notebook Gamer', 'Eletrônicos', 6800.00, 2, 20.00, 2024),
('Mousepad XXL', 'Acessórios', 60.00, 14, 0.00, 2023),
('Cabo HDMI 2m', 'Acessórios', 35.00, 22, 0.00, 2022),
('Projetor', 'Eletrônicos', 2500.00, 2, 15.00, 2024),
('Tripé Fotográfico', 'Acessórios', 190.00, 6, 5.00, 2022),
('Câmera DSLR', 'Eletrônicos', 5200.00, 1, 18.00, 2024),
('Cartucho Impressora', 'Eletrônicos', 110.00, 10, 0.00, 2023),
('Calculadora Científica', 'Papelaria', 180.00, 13, 5.00, 2023),
('Livro SQL Básico', 'Livros', 65.00, 25, 0.00, 2024);

INSERT INTO pessoa (id, nome, sobrenome, idade, empresa) VALUES
(1, 'João', 'Silva', 28, 'Tech Solutions'),
(2, 'Ana', 'Souza', 34, 'HealthCorp'),
(3, 'Carlos', 'Pereira', 41, 'Eco Energia'),
(4, 'Mariana', 'Almeida', 25, 'InovaWeb'),
(5, 'Lucas', 'Martins', 31, 'BlueSoft'),
(6, 'Fernanda', 'Castro', 38, 'EducaMais'),
(7, 'Paulo', 'Lima', 29, 'SmartBuild'),
(8, 'Juliana', 'Moura', 27, 'AgroVita'),
(9, 'Ricardo', 'Gomes', 33, 'VitaMed'),
(10, 'Aline', 'Fernandes', 36, 'MovTech'),
(11, 'Felipe', 'Rodrigues', 40, 'NexusPay'),
(12, 'Camila', 'Dias', 24, 'ClickApps'),
(13, 'Bruno', 'Oliveira', 39, 'SoluTI'),
(14, 'Patrícia', 'Freitas', 32, 'ArchiPlan'),
(15, 'Gabriel', 'Mendes', 26, 'RedTree'),
(16, 'Beatriz', 'Vieira', 30, 'FutureLog'),
(17, 'Diego', 'Costa', 35, 'MedLine'),
(18, 'Larissa', 'Teixeira', 28, 'EcoMarket'),
(19, 'Thiago', 'Carvalho', 31, 'LogMaster'),
(20, 'Rafaela', 'Batista', 37, 'SoftEdu'),
(21, 'Vinícius', 'Ramos', 29, 'HostNet'),
(22, 'Débora', 'Araújo', 33, 'DigiTools'),
(23, 'Mateus', 'Nascimento', 42, 'PlanEng'),
(24, 'Renata', 'Barros', 27, 'GreenFarm'),
(25, 'Eduardo', 'Farias', 34, 'NetPlus'),
(26, 'Isabela', 'Santos', 26, 'eMarket'),
(27, 'Leonardo', 'Nascimento', 38, 'BrightDev'),
(28, 'Tatiane', 'Monteiro', 30, 'SkyLine'),
(29, 'André', 'Ribeiro', 36, 'MobConnect'),
(30, 'Sofia', 'Lopes', 25, 'DataBridge');

insert into usuario (nome) values ('Matheus');
insert into usuario (nome) values ('João');
insert into usuario (nome) values ('Maria');
insert into usuario (nome) values ('Marina');
insert into usuario (nome) values ('Jéssica');
insert into usuario (nome) values ('Sophia');
insert into usuario (nome) values ('Isabelle');
insert into usuario (nome) values ('Yuri');
insert into usuario (nome) values ('Rafael');
insert into usuario (nome) values ('Bento');

INSERT INTO livro (titulo, autor, categoria)
VALUES
    ('Design Patterns: Elements of Reusable Object-Oriented Software', 'Erich Gamma, Richard Helm, Ralph Johnson, John Vlissides', 'Programação'),
    ('Clean Code: A Handbook of Agile Software Craftsmanship', 'Robert C. Martin', 'Programação'),
    ('The Pragmatic Programmer: Your Journey to Mastery', 'David Thomas, Andrew Hunt', 'Programação'),
    ('Database Systems: The Complete Book', 'Hector Garcia-Molina, Jeffrey D. Ullman, Jennifer Widom', 'Banco de Dados'),
    ('Computer Networking: A Top-Down Approach', 'James F. Kurose, Keith W. Ross', 'Redes'),
    ('Crime e Castigo', 'Fiódor Dostoiévski', 'Drama'),
    ('O Senhor dos Anéis', 'J.R.R. Tolkien', 'Fantasia'),
    ('O Apanhador no Campo de Centeio', 'J.D. Salinger', 'Contemporâneo'),
    ('O Pequeno Príncipe', 'Antoine de Saint-Exupéry', 'Infantil'),
    ('O Sol é para Todos', 'Harper Lee', 'Drama'),
    ('A Revolução dos Bichos', 'George Orwell', 'Fábula'),
    ('Matar um Rouxinol', 'Harper Lee', 'Ficção'),
    ('A Menina que Roubava Livros', 'Markus Zusak', 'Histórico'),
    ('As Crônicas de Nárnia', 'C.S. Lewis', 'Fantasia'),
    ('A Metamorfose', 'Franz Kafka', 'Absurdo'),
    ('O Médico e o Monstro', 'Robert Louis Stevenson', 'Gótico'),
    ('O Retrato de Dorian Gray', 'Oscar Wilde', 'Filosófico'),
    ('Anna Karenina', 'Lev Tolstói', 'Romance'),
    ('O Hobbit', 'J.R.R. Tolkien', 'Fantasia Épica');

INSERT INTO emprestimo (livro, usuario, dataDevolucao) VALUES
	(1, 1, '2025-10-01'),
	(2, 1, '2025-10-02'),
	(3, 2, '2025-10-03'),
	(4, 2, '2025-10-04'),
	(5, 3, '2025-10-05'),
	(6, 3, '2025-10-06'),
	(7, 4, '2025-10-07'),
	(8, 4, '2025-10-08'),
	(9, 5, '2025-10-09'),
	(10, 5, '2025-10-10'),
	(11, 6, '2025-10-11'),
	(12, 6, '2025-10-12'),
	(13, 7, '2025-10-13'),
	(14, 7, '2025-10-14'),
	(15, 8, '2025-10-15'),
	(16, 8, '2025-10-16'),
	(17, 9, '2025-10-17'),
	(18, 9, '2025-10-18'),
	(19, 10, '2025-10-19'),
	(1, 10, '2025-10-20'),
	(2, 1, '2025-10-21'),
	(3, 1, '2025-10-22'),
	(4, 2, '2025-10-23'),
	(5, 2, '2025-10-24'),
	(6, 3, '2025-10-25'),
	(7, 3, '2025-10-26'),
	(8, 4, '2025-10-27'),
	(9, 4, '2025-10-28'),
	(10, 5, '2025-10-29'),
	(11, 5, '2025-10-30'),
	(12, 6, '2025-10-31'),
	(13, 6, '2025-11-01'),
	(14, 7, '2025-11-02'),
	(15, 7, '2025-11-03'),
	(16, 8, '2025-11-04'),
	(17, 8, '2025-11-05'),
	(18, 9, '2025-11-06'),
	(19, 9, '2025-11-07'),
	(1, 10, '2025-11-08'),
	(2, 10, '2025-11-09'),
	(3, 1, '2025-11-10'),
	(4, 2, '2025-11-11'),
	(5, 3, '2025-11-12'),
	(6, 4, '2025-11-13'),
	(7, 5, '2025-11-14'),
	(8, 6, '2025-11-15'),
	(9, 7, '2025-11-16'),
	(10, 8, '2025-11-17'),
	(11, 9, '2025-11-18'),
	(12, 10, '2025-11-19'),
	(13, 1, '2025-11-20'),
	(14, 2, '2025-11-21'),
	(15, 3, '2025-11-22'),
	(16, 4, '2025-11-23'),
	(17, 5, '2025-11-24'),
	(18, 6, '2025-11-25'),
	(19, 7, '2025-11-26'),
	(1, 8, '2025-11-27'),
	(2, 9, '2025-11-28'),
	(3, 10, '2025-11-29'),
	(4, 1, '2025-11-30'),
	(5, 2, '2025-12-01'),
	(6, 3, '2025-12-02'),
	(7, 4, '2025-12-03'),
	(8, 5, '2025-12-04'),
	(9, 6, '2025-12-05'),
	(10, 7, '2025-12-06'),
	(11, 8, '2025-12-07'),
	(12, 9, '2025-12-08'),
	(13, 10, '2025-12-09'),
	(14, 1, '2025-12-10'),
	(15, 2, '2025-12-11'),
	(16, 3, '2025-12-12'),
	(17, 4, '2025-12-13'),
	(18, 5, '2025-12-14'),
	(19, 6, '2025-12-15'),
	(1, 7, '2025-12-16'),
	(2, 8, '2025-12-17'),
	(3, 9, '2025-12-18'),
	(4, 10, '2025-12-19'),
	(5, 1, '2025-12-20'),
	(6, 2, '2025-12-21'),
	(7, 3, '2025-12-22'),
	(8, 4, '2025-12-23'),
	(9, 5, '2025-12-24'),
	(10, 6, '2025-12-25'),
	(11, 7, '2025-12-26'),
	(12, 8, '2025-12-27'),
	(13, 9, '2025-12-28'),
	(14, 10, '2025-12-29');
