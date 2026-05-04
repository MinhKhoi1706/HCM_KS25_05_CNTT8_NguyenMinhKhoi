CREATE DATABASE  ESportsManagement;
USE  ESportsManagement;
DROP DATABASE ESportsManagement;

CREATE TABLE teams(
	team_id VARCHAR(10) PRIMARY KEY,
    team_name VARCHAR(50) NOT NULL,
    nation VARCHAR(50) NOT NULL,
    owner_team VARCHAR(50),
    publish_year DATE NOT NULL
);

CREATE TABLE players(
	player_id VARCHAR(10) PRIMARY KEY,
    full_name VARCHAR(50) NOT NULL,
    nickname VARCHAR(50) NOT NULL,
    location VARCHAR(50) NOT NULL,
    wage DECIMAL(15,2) NOT NULL
);

CREATE TABLE matches(
	match_id VARCHAR(10) PRIMARY KEY,
    match_start DATETIME NOT NULL,
    result VARCHAR(20) NOT NULL,
    team_id VARCHAR(10),
    CONSTRAINT FOREIGN KEY (team_id) REFERENCES teams(team_id)
);

CREATE TABLE match_statistices(
	match_statistice_id VARCHAR(10) PRIMARY KEY,
    kills INT DEFAULT 0,
    death INT DEFAULT 0,
    assists INT DEFAULT 0,
    match_id VARCHAR(10),
    player_id VARCHAR(10),
    CONSTRAINT FOREIGN KEY (match_id) REFERENCES matches(match_id),
    CONSTRAINT FOREIGN KEY (player_id) REFERENCES players(player_id)
);

-- Thêm cột GiaiThuong (kiểu số) vào bảng Match.
ALTER TABLE matches ADD prize INT NOT NULL;

-- Alter: Đổi tên cột Quoc gia thành Khu Vuc.
ALTER TABLE teams RENAME COLUMN nation TO area;

-- Drop: Viết câu lệnh xóa bảng Match_Statistic và bảng Match.
DROP TABLE match_statistices;
DROP TABLE matches;

-- Insert: Thêm ít nhất 5 bản ghi cho mỗi bảng
INSERT INTO teams
VALUES	("A01","SGP","Việt Nam","Nguyễn Minh Khôi","2020-06-13"),
	("A02","CMK","Việt Nam",NULL,"2022-06-13"),
	("A03","ABCD","Việt Nam",NULL,"2020-08-21"),
	("A04","Rikkie","Việt Nam","Nguyễn Khôi","2019-06-22"),
	("A05","SGP1000","Việt Nam","Nguyễn Văn A","2024-12-13");
    
INSERT INTO players
VALUES	("B01","Nguyễn Minh A","ANMinh","Jungler",100000000),
		("B02","Nguyễn Minh E","ENMinh","Mid",56000000),
		("B03","Nguyễn Minh B","BNMinh","Top",132000000),
		("B04","Nguyễn Minh C","CNMinh","Mid",155000000),
		("B05","Nguyễn Minh D","DNMinh","AD",21000000);
        
INSERT INTO matches
VALUES	("MS_007","2026-02-12 12:30:50","0 4","A01",100000000),
("MS_001","2026-01-15 12:30:50","0 9","A01",50000000),
("MS_002","2026-04-12 12:40:50","5 0","A04",155000000),
("MS_003","2026-05-10 09:40:50","4 2","A04",132000000),
("MS_004","2026-06-09 12:36:50","5 5","A05",20000000);

INSERT INTO match_statistices
VALUES	("C01",12,30,23,"MS_007","B01"),
		("C02",13,34,33,"MS_001","B02"),
		("C03",1,35,34,"MS_002","B03"),
		("C04",2,35,45,"MS_003","B04"),
		("C05",45,38,55,"MS_004","B05");

-- Update: Tăng mức lương thêm 20% cho tất cả các tuyển thủ có vị trí thi đấu là 'Jungler' (Đi rừng).
SET SQL_SAFE_UPDATES = 0;
UPDATE players 
SET wage = wage + wage * 0.2
WHERE location = "Jungler";

-- Delete: Xóa thông tin những đội tuyển không có thông tin về Chu so huu (Giá trị là NULL).
DELETE teams
FROM teams
WHERE owner_team IS NULL;

-- Tìm tất cả các tuyển thủ có mức lương nằm trong khoảng từ 50 triệu đến 150 triệu.
SELECT * FROM players
WHERE wage > 50000000 AND wage < 150000000;

-- Liệt kê danh sách các trận đấu có mã trận là 'MS_007'.
SELECT * FROM matches
WHERE match_id = "MS_007";

-- Tìm danh sách Nickname và Vị trí thi đấu của những tuyển thủ thuộc các đội tuyển có Khu Vuc là 'Vietnam' (VN).
SELECT nickname,location FROM players
WHERE area = "Việt Nam";