USE ResumeMakerDb;
GO

CREATE TABLE experiences (
	experience_id INT IDENTITY(1,1)
		CONSTRAINT pk_experiences
		PRIMARY KEY,
	resume_id INT NOT NULL
		CONSTRAINT fk_experiences_resumes
		FOREIGN KEY
		REFERENCES resumes(resume_id),
	company_name VARCHAR(255) NOT NULL,
	job_title VARCHAR(255) NOT NULL,
	start_date DATE NOT NULL,
	end_date DATE NULL,
	position INT NOT NULL
		CONSTRAINT ck_experiences_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_experiences_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_experiences_updated_at
		DEFAULT	SYSDATETIME()
);
GO