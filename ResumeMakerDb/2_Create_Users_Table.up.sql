USE ResumeMakerDb;
GO

CREATE TABLE users (
	user_id INT IDENTITY(1,1)
		CONSTRAINT pk_users
		PRIMARY KEY (user_id),
	first_name VARCHAR(255) NOT NULL,
	last_name VARCHAR(255) NOT NULL,
	email VARCHAR(255) NOT NULL
		CONSTRAINT uq_users_email
		UNIQUE (email),
	phone_number VARCHAR(255) NOT NULL,
	city VARCHAR(255) NOT NULL,
	country VARCHAR(255) NOT NULL,
	is_selected BIT NOT NULL
		CONSTRAINT df_users_is_selected
		DEFAULT 0,
	position INT NOT NULL
		CONSTRAINT ck_users_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_users_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_users_updated_at
		DEFAULT SYSDATETIME()
);
GO