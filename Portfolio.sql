CREATE DATABASE Portfolio

-- =========================================
-- Profile Table
-- =========================================
CREATE TABLE Profiles (
    Id NVARCHAR(50) PRIMARY KEY,
    FirstName NVARCHAR(100) NOT NULL,
    LastName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(255) UNIQUE NOT NULL,
    Bio NVARCHAR(MAX),
    AvatarUrl NVARCHAR(500),
    ResumeUrl NVARCHAR(500),
    LinkedInUrl NVARCHAR(500),
    GitHubUrl NVARCHAR(500)
);

-- =========================================
-- Projects Table
-- =========================================
CREATE TABLE Projects (
    Id NVARCHAR(50) PRIMARY KEY,
    ProfileId NVARCHAR(50) NOT NULL,
    Title NVARCHAR(200) NOT NULL,
    Description NVARCHAR(MAX),
    ImageUrl NVARCHAR(500),
    LiveDemoUrl NVARCHAR(500),
    RepoUrl NVARCHAR(500),
    Featured BIT DEFAULT 0,
    CreatedAt DATETIME2 DEFAULT GETDATE(),

    CONSTRAINT FK_Projects_Profiles
        FOREIGN KEY (ProfileId) REFERENCES Profiles(Id)
        ON DELETE CASCADE
);

-- =========================================
-- Skills Table
-- =========================================
CREATE TABLE Skills (
    Id NVARCHAR(50) PRIMARY KEY,
    ProfileId NVARCHAR(50) NOT NULL,
    Name NVARCHAR(100) NOT NULL,
    Category NVARCHAR(100),
    Proficiency NVARCHAR(50),

    CONSTRAINT FK_Skills_Profiles
        FOREIGN KEY (ProfileId) REFERENCES Profiles(Id)
        ON DELETE CASCADE
);

-- =========================================
-- Experience Table
-- =========================================
CREATE TABLE Experience (
    Id NVARCHAR(50) PRIMARY KEY,
    ProfileId NVARCHAR(50) NOT NULL,
    Company NVARCHAR(200) NOT NULL,
    Role NVARCHAR(150) NOT NULL,
    Description NVARCHAR(MAX),
    StartDate DATE NOT NULL,
    EndDate DATE NULL,
    IsCurrent  BIT DEFAULT 0,

    CONSTRAINT FK_Experience_Profiles
        FOREIGN KEY (ProfileId) REFERENCES Profiles(Id)
        ON DELETE CASCADE
);

-- =========================================
-- Education Table
-- =========================================
CREATE TABLE Education (
    Id NVARCHAR(50) PRIMARY KEY,
    ProfileId NVARCHAR(50) NOT NULL,
    Institution NVARCHAR(200) NOT NULL,
    Degree NVARCHAR(150),
    Field NVARCHAR(150),
    GraduationYear INT,

    CONSTRAINT FK_Education_Profiles
        FOREIGN KEY (ProfileId) REFERENCES Profiles(Id)
        ON DELETE CASCADE
);

-- =========================================
-- Messages Table
-- =========================================
CREATE TABLE Messages (
    Id NVARCHAR(50) PRIMARY KEY,
    ProfileId NVARCHAR(50) NOT NULL,
    SenderName NVARCHAR(150) NOT NULL,
    SenderEmail NVARCHAR(255) NOT NULL,
    Subject NVARCHAR(200),
    Body NVARCHAR(MAX),
    SentAt DATETIME2 DEFAULT GETDATE(),
    IsRead BIT DEFAULT 0,

    CONSTRAINT FK_Messages_Profiles
        FOREIGN KEY (ProfileId) REFERENCES Profiles(Id)
        ON DELETE CASCADE
);