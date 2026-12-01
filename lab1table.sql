CREATE TABLE Товар (
    код_товара INT PRIMARY KEY,
    название VARCHAR(255) NOT NULL,
    число_штук_в_упаковке INT,
    цвет VARCHAR(50),
    характеристики TEXT,
    страна_производства VARCHAR(100),
    производитель VARCHAR(150),
    срок_годности DATE
);

CREATE TABLE Размещение (
    номер_склада INT PRIMARY KEY,
    код_товара INT,
    количество_упаковок INT,
    дата_отгрузки DATE,
    вес DECIMAL(10, 2),
    отметка_о_получении BOOLEAN,
    FOREIGN KEY (код_товара) REFERENCES Товар(код_товара)
);
