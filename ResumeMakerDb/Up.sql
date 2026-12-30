USE master;

:setvar root ./ResumeMakerDb

:r $(root)/1_Create_Empty_Database.up.sql
:r $(root)/2_Create_Users_Table.up.sql
:r $(root)/3_Create_Links_Table.up.sql
:r $(root)/4_Create_Resumes_Table.up.sql
:r $(root)/5_Create_Educations_Table.up.sql
:r $(root)/6_Create_Experiences_Table.up.sql
:r $(root)/7_Create_ExperienceDescriptions_Table.up.sql
:r $(root)/8_Create_SkillCategories_Table.up.sql
:r $(root)/9_Create_Skills_Table.up.sql