# 📝 E-Newspaper Management System (CSDL Quản Lý Trang Báo Điện Tử)

An E-Newspaper Relational Database System implemented in SQL Server. This project models the operational structure of an online news platform, covering user roles management, structured categorization of news articles, user engagement (comments and ratings), and complex analytical queries for business intelligence.

## 📌 Project Overview
The core objective of this project is to model and analyze data from an e-newspaper platform. It structures how users (Guests, Reporters, Editors) interact with news content through categorization, content creation, editorial approval, and reader engagement features.

### Key Features
* **Role-Based User Management:** Strictly categorizes users and establishes validation checks for database security.
* **Hierarchical Content Structuring:** Two-tier classification utilizing Categories (*TheLoai*) and Topics (*ChuDe*).
* **Editorial Workflow Tracking:** Tracks submission logs and maps independent relationships for authors vs. content reviewers.
* **Reader Engagement Metrics:** Logs user interaction details via structured ratings and a commenting system.
* **Advanced Analytics:** Leverages multi-table JOINS, Common Table Expressions (CTEs), Subqueries, and Window Functions for system reporting.

---

## 📐 Database Schema & Structure

The database consists of **6 primary tables**:
[TheLoai] ──(1:N)──> [ChuDe] ──(1:N)──> [BaiBao] <──(1:N)── [BinhLuan]
▲                   ▲
│ (1:N)             │ (1:N)
[NguoiDung] ──────────────┘
│
└───(1:N)───> [DanhGia] <──(1:N)─── [BaiBao]
### Table Definitions

1.  **NguoiDung (Users):** Stores accounts, credentials, and structural attributes for platform users.
    * *Roles:* `Khach` (Guest), `PhongVien` (Reporter), `BienTapVien` (Editor).
2.  **TheLoai (Categories):** Broad classification areas for news (e.g., Social, Science, Business).
3.  **ChuDe (Topics):** Granular sub-categories mapped directly underneath specific Categories.
4.  **BaiBao (Articles):** Core metadata for news entries including authors, editors, submission/publishing timelines, and body content.
5.  **BinhLuan (Comments):** Logs readers' comments linked to specific articles.
6.  **DanhGia (Ratings):** Structured article evaluation scores given by system users.

---

## 🔒 Data Integrity & Constraints

To ensure optimal data entry and business-logic verification, several SQL constraints are explicitly enforced:
* **Primary & Foreign Keys:** Established across all reference dimensions to maintain strict referential integrity.
* **Role Enforcement (`chkVaiTro`):** Constrains roles strictly to `'Khach'`, `'PhongVien'`, or `'BienTapVien'`.
* **Timeline Logic Checks (`chkNgaySinh`):** Ensures a user's date of birth occurs prior to their account generation timestamp (`NgaySinh < NgayTaoTK`).
* **Format Rules:** Validates that phone numbers (`chkSoDienThoai`) and operational passwords (`chkMatKhau`) conform exactly to required operational character lengths.

---

## ⚡ Technical SQL Implementation & Query Highlights

The project code contains advanced database techniques used to optimize analytics:

### 1. Complex Multi-Table Joins
Implements cross-functional evaluation leveraging `LEFT OUTER JOIN`, `RIGHT OUTER JOIN`, `FULL OUTER JOIN`, and `INNER JOIN` logic to capture user interaction trends.

### 2. Window Functions & Aggregations
Identifies category density distributions using `GROUP BY`, `HAVING`, and sorted ordering.
```sql
SELECT MaSoTL AS Thể_Loại, COUNT(MaSoCD) AS Số_Lượng_Chủ_Đề
FROM dbo.ChuDe
GROUP BY MaSoTL
HAVING COUNT(MaSoCD) > 1
ORDER BY COUNT(MaSoCD) ASC;
### 3. Common Table Expressions (CTEs) & Subqueries
Simplifies data isolation pipelines for cross-referencing author profiles with article text logs.
WITH BaiBao_TacGia AS (
    SELECT MaSoBB, TieuDe, NDTomTat, TacGia
    FROM dbo.BaiBao
    JOIN dbo.NguoiDung ON dbo.NguoiDung.MaSoND = dbo.BaiBao.TacGia
)
SELECT * FROM BaiBao_TacGia;
###4. Custom User-Defined Functions (UDFs)
Incorporates an inline Table-Valued Function (FU_BinhLuan) utilizing the DENSE_RANK() analytic function to isolate and retrieve the top 2 most heavily discussed platform articles dynamically.
CREATE OR ALTER FUNCTION FU_BinhLuan()
RETURNS TABLE AS RETURN (
    SELECT * FROM (
        SELECT BaiBao.MaSoBB, COUNT(BaiBao.MaSoBB) AS BinhLuan, 
               DENSE_RANK() OVER(ORDER BY COUNT(BaiBao.MaSoBB) DESC) AS Thứ_Tự
        FROM BaiBao, BinhLuan
        WHERE BaiBao.MaSoBB = BinhLuan.MaSoBB
        GROUP BY BaiBao.MaSoBB
    ) as t
    WHERE t.Thứ_Tự <= 2
);
How to Run the Project
Open SQL Server Management Studio (SSMS).

Connect to your local SQL Server Database Instance.

Clone or download this repository, then open the TRANGBAO.sql file.

Execute the script (F5) to build the database container, initialize schema constraints, and populate mock validation tables automatically.

(Optional) Attach the included .mdf and .ldf files directly inside SSMS if you prefer attaching binary database files over rendering script executions.
