USE ResumeMakerDb;
GO

CREATE TABLE links (
	link_id INT IDENTITY(1,1)
		CONSTRAINT pk_links
		PRIMARY KEY (link_id),
	user_id INT NOT NULL
		CONSTRAINT fk_links_users
		FOREIGN KEY
		REFERENCES users(user_id),
	name VARCHAR(255) NOT NULL,
	url VARCHAR(255) NOT NULL,
	is_visible BIT NOT NULL
		CONSTRAINT df_links_is_visible
		DEFAULT 1,
	position INT NOT NULL
		CONSTRAINT ck_links_position
		CHECK (position >= 0),
	created_at DATETIME2 NOT NULL
		CONSTRAINT df_links_created_at
		DEFAULT SYSDATETIME(),
	updated_at DATETIME2 NOT NULL
		CONSTRAINT df_links_updated_at
		DEFAULT SYSDATETIME()
);
GO