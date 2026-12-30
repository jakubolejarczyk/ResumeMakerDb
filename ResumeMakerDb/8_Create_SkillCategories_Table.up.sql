USE ResumeMakerDb;
GO

CREATE TABLE skill_categories (
	skill_category_id INT IDENTITY(1,1)
		CONSTRAINT pk_skill_categories
		PRIMARY KEY,
	resume_id INT NOT NULL
		CONSTRAINT fk_skill_categories_resumes
		FOREIGN KEY
		REFERENCES resumes(resume_id),
	name VARCHAR(255) NOT NULL,
	position INT NOT NULL
		CONSTRAINT ck_skill_categories_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_skill_categories_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_skill_categories_updated_at
		DEFAULT SYSDATETIME()
);
GO