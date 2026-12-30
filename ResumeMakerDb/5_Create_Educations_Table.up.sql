USE ResumeMakerDb;
GO

CREATE TABLE educations (
	education_id INT IDENTITY(1,1)
		CONSTRAINT pk_educations
		PRIMARY KEY,
	resume_id INT NOT NULL
		CONSTRAINT fk_educations_resumes
		FOREIGN KEY
		REFERENCES resumes(resume_id),
	institution_name VARCHAR(255) NOT NULL,
	field_of_study VARCHAR(255) NOT NULL,
	degree VARCHAR(255) NOT NULL,
	start_year INT NOT NULL,
	end_year INT NULL,
	position INT NOT NULL
		CONSTRAINT ck_educations_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_educations_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_educations_updated_at
		DEFAULT SYSDATETIME()
);
GO