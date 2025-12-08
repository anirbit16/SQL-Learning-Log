-- 2. Create Users table if not exists
-- Prevents errors on repeated execution
------------------------------------------------------------
IF NOT EXISTS(
SELECT 1
FROM sys.tables
WHERE name='Users'
)
BEGIN
	CREATE TABLE USERS(
			user_id INT IDENTITY(1,1) PRIMARY KEY,
			name VARCHAR(255) NOT NULL,
			email VARCHAR(255) NOT NULL UNIQUE,
			password_hash VARCHAR(255) NOT NULL,
			created_at DATETIME DEFAULT GETDATE()
	);
	PRINT('Users Table created');
END
ELSE
BEGIN	
	PRINT('Table Users Already Exists')
END
GO