USE ResumeMakerDb;
GO

CREATE TABLE resumes (
	resume_id INT IDENTITY(1,1)
		CONSTRAINT pk_resumes
		PRIMARY KEY,
	user_id INT NOT NULL
		CONSTRAINT fk_resumes_users
		FOREIGN KEY
		REFERENCES users(user_id),
	name VARCHAR(255) NOT NULL,
	job_title VARCHAR(255) NOT NULL,
	summary VARCHAR(MAX) NOT NULL,
	is_selected BIT NOT NULL
		CONSTRAINT df_resumes_is_selected
		DEFAULT 0,
	position INT NOT NULL
		CONSTRAINT ck_resumes_position
		CHECK(position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_resumes_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_resumes_updated_at
		DEFAULT SYSDATETIME()
);
GO