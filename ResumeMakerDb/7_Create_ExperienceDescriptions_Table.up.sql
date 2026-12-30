USE ResumeMakerDb;
GO

CREATE TABLE experience_descriptions (
	experience_description_id INT IDENTITY(1,1)
		CONSTRAINT pk_experience_descriptions
		PRIMARY KEY,
	experience_id INT NOT NULL
		CONSTRAINT fk_experience_descriptions_experiences
		FOREIGN KEY
		REFERENCES experiences(experience_id),
	description VARCHAR(MAX) NOT NULL,
	position INT NOT NULL
		CONSTRAINT ck_experience_descriptions_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_experience_descriptions_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_experience_descriptions_updated_at
		DEFAULT SYSDATETIME()
);
GO