-- sample_data.sql（研修用の代わりのサンプル。会社の配布ファイルが届いたらそちらを優先）
-- 表: departments（部署）, employees（社員）, orders（受注）
-- 金額・月給の単位は「千円」

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  id   INT PRIMARY KEY,
  name VARCHAR(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE employees (
  id            INT PRIMARY KEY,
  name          VARCHAR(50) NOT NULL,
  department_id INT NOT NULL,
  hire_year     INT NOT NULL,
  salary        INT NOT NULL,
  FOREIGN KEY (department_id) REFERENCES departments(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE orders (
  id          INT PRIMARY KEY AUTO_INCREMENT,
  order_date  DATE NOT NULL,
  employee_id INT NOT NULL,
  customer    VARCHAR(50) NOT NULL,
  amount      INT NOT NULL,
  FOREIGN KEY (employee_id) REFERENCES employees(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO departments (id, name) VALUES
(1, '営業部'),
(2, '開発部'),
(3, '総務部'),
(4, '企画部');

INSERT INTO employees (id, name, department_id, hire_year, salary) VALUES
(101, '佐藤 一郎',   1, 2015, 380),
(102, '鈴木 花子',   2, 2018, 340),
(103, '高橋 健太',   2, 2020, 310),
(104, '田中 美咲',   1, 2021, 280),
(105, '伊藤 翔',     3, 2016, 330),
(106, '渡辺 さくら', 2, 2022, 270),
(107, '山本 大輔',   4, 2019, 300),
(108, '中村 優子',   1, 2023, 250),
(109, '小林 拓也',   2, 2024, 240),
(110, '加藤 あおい', 3, 2025, 230),
(111, '佐々木 蓮',   1, 2026, 220),
(112, '山田 結衣',   4, 2026, 225),
(113, '佐野 直樹',   2, 2017, 360),
(114, '松本 陽菜',   3, 2020, 260),
(115, '井上 誠',     4, 2014, 400);

INSERT INTO orders (order_date, employee_id, customer, amount) VALUES
('2026-01-08', 101, 'アルファ商事',   520),
('2026-01-15', 104, 'ベータ工業',     180),
('2026-01-22', 101, 'ガンマ物産',     340),
('2026-02-03', 108, 'デルタ食品',     120),
('2026-02-10', 107, 'アルファ商事',   260),
('2026-02-18', 115, 'イプシロン電機', 610),
('2026-02-25', 104, 'ガンマテック',   290),
('2026-03-04', 101, 'ベータ工業',     450),
('2026-03-12', 112, 'デルタ食品',     150),
('2026-03-19', 115, 'アルファ商事',   380),
('2026-03-27', 108, 'ガンマ物産',     210),
('2026-04-02', 101, 'イプシロン電機', 700),
('2026-04-09', 104, 'アルファ商事',   330),
('2026-04-16', 111, 'ベータ工業',      90),
('2026-04-23', 107, 'ガンマテック',   410),
('2026-05-07', 115, 'デルタ食品',     270),
('2026-05-14', 101, 'アルファ商事',   300),
('2026-05-21', 108, 'イプシロン電機', 160),
('2026-05-28', 112, 'ガンマ物産',     240),
('2026-06-04', 104, 'ベータ工業',     550),
('2026-06-11', 111, 'デルタ食品',     130),
('2026-06-18', 115, 'ガンマテック',   480),
('2026-06-25', 107, 'アルファ商事',   200),
('2026-07-02', 101, 'ベータ工業',     360),
('2026-07-09', 104, 'イプシロン電機', 220);
