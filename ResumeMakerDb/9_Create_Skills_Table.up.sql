USE ResumeMakerDb;
GO

CREATE TABLE skills (
	skill_id INT IDENTITY(1,1)
		CONSTRAINT pk_skills
		PRIMARY KEY,
	skill_category_id INT NOT NULL
		CONSTRAINT fk_skills_skill_categories
		FOREIGN KEY
		REFERENCES skill_categories(skill_category_id),
	name VARCHAR(255) NOT NULL,
	position INT NOT NULL
		CONSTRAINT ck_skills_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_skills_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_skills_updated_at
		DEFAULT SYSDATETIME()
);
GO