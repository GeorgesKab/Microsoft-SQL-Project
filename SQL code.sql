CREATE DATABASE SocialMedia;

CREATE TABLE [User] (
    UserID INT PRIMARY KEY NOT NULL,
    UserName NVARCHAR(255) NOT NULL,
    Email NVARCHAR(100) NOT NULL,
    Password NVARCHAR(100) NOT NULL,
    RegistrationDate DATE NOT NULL
);

CREATE TABLE Profile (
    ProfileID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    ProfilePhoto VARCHAR(255) NULL,
    Bio TEXT NULL,
    Location VARCHAR(100) NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID)
);

CREATE TABLE Post (
    PostID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    PostContent VARCHAR(MAX) NOT NULL,
    PostDate DATE NOT NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID)
);

CREATE TABLE Story (
    StoryID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    StoryContent TEXT NOT NULL,
    StoryDate DATE NOT NULL,
    TimeLimit INT NOT NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID)
);

CREATE TABLE Image (
    ImageID INT PRIMARY KEY NOT NULL,
    ImageURL VARCHAR(255) NOT NULL,
    PostID INT NULL,
    StoryID INT NULL,
    FOREIGN KEY (PostID) REFERENCES Post(PostID),
    FOREIGN KEY (StoryID) REFERENCES Story(StoryID)
);

CREATE TABLE Video (
    VideoID INT PRIMARY KEY NOT NULL,
    VideoURL VARCHAR(255) NOT NULL,
    Length INT NOT NULL,
    PostID INT NULL,
    StoryID INT NULL,
    FOREIGN KEY (PostID) REFERENCES Post(PostID),
    FOREIGN KEY (StoryID) REFERENCES Story(StoryID)
);

CREATE TABLE Comment (
    CommentID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    PostID INT NOT NULL,
    CommentContent TEXT NOT NULL,
    CommentDate DATE NOT NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID),
    FOREIGN KEY (PostID) REFERENCES Post(PostID)
);

CREATE TABLE [Like] (
    LikeID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    PostID INT NOT NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID),
    FOREIGN KEY (PostID) REFERENCES Post(PostID)
);

CREATE TABLE ShareOption (
    ShareID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    PostID INT NOT NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID),
    FOREIGN KEY (PostID) REFERENCES Post(PostID)
);

CREATE TABLE FriendRequest (
    RequestID INT PRIMARY KEY NOT NULL,
    SenderID INT NOT NULL,
    ReceiverID INT NOT NULL,
    FOREIGN KEY (SenderID) REFERENCES [User](UserID),
    FOREIGN KEY (ReceiverID) REFERENCES [User](UserID)
);

CREATE TABLE Search (
    SearchID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    SearchResults TEXT NOT NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID)
);

CREATE TABLE Message (
    MessageID INT PRIMARY KEY NOT NULL,
    SenderID INT NOT NULL,
    RecipientID INT NOT NULL,
    MessageContent TEXT NOT NULL,
    FOREIGN KEY (SenderID) REFERENCES [User](UserID),
    FOREIGN KEY (RecipientID) REFERENCES [User](UserID)
);

CREATE TABLE Notification (
    NotificationID INT PRIMARY KEY NOT NULL,
    ReceiverID INT NOT NULL,
    NotificationType VARCHAR(50) NOT NULL,
    FOREIGN KEY (ReceiverID) REFERENCES [User](UserID)
);

CREATE TABLE [Group] (
    GroupID INT PRIMARY KEY NOT NULL,
    GroupName VARCHAR(100) NOT NULL,
    GroupDescription TEXT NULL
);

CREATE TABLE UserGroupRelation (
    GroupID INT NOT NULL,
    UserID INT NOT NULL,
    PRIMARY KEY (GroupID, UserID),
    FOREIGN KEY (GroupID) REFERENCES [Group](GroupID),
    FOREIGN KEY (UserID) REFERENCES [User](UserID)
);

CREATE TABLE Event (
    EventID INT PRIMARY KEY NOT NULL,
    UserID INT NOT NULL,
    EventName VARCHAR(100) NOT NULL,
    EventDate DATE NOT NULL,
    EventPlace VARCHAR(100) NOT NULL,
    EventDescription VARCHAR(MAX) NULL,
    FOREIGN KEY (UserID) REFERENCES [User](UserID)
);

INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (10, 'user10', 'user10@example.com', 'pass', '2021-08-08');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (11, 'user11', 'user11@example.com', 'pass', '2017-10-03');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (12, 'user12', 'user12@example.com', 'pass', '2003-06-07');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (13, 'user13', 'user13@example.com', 'pass', '2005-07-07');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (14, 'user14', 'user14@example.com', 'pass', '2012-03-03');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (15, 'user15', 'user15@example.com', 'pass', '2020-08-08');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (16, 'user16', 'user16@example.com', 'pass', '2008-02-16');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (17, 'user17', 'user17@example.com', 'pass', '2003-07-06');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (18, 'user18', 'user18@example.com', 'pass', '2016-11-26');
INSERT INTO [User] (UserID, UserName, Email, Password, RegistrationDate) VALUES (19, 'user19', 'user19@example.com', 'pass', '2004-04-17');

INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (10, 10, 'profile10.jpg', 'Bio 10', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (11, 11, 'profile11.jpg', 'Bio 11', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (12, 12, 'profile12.jpg', 'Bio 12', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (13, 13, 'profile13.jpg', 'Bio 13', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (14, 14, 'profile14.jpg', 'Bio 14', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (15, 15, 'profile15.jpg', 'Bio 15', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (16, 16, 'profile16.jpg', 'Bio 16', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (17, 17, 'profile17.jpg', 'Bio 17', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (18, 18, 'profile18.jpg', 'Bio 18', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (19, 19, 'profile19.jpg', 'Bio 19', 'city');
INSERT INTO Profile (ProfileID, UserID, ProfilePhoto, Bio, Location) VALUES (20, 20, 'profile20.jpg', 'Bio 20', 'city');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (1, 18, 'Post content 1', '2022-12-28');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (2, 20, 'Post content 2', '2020-07-20');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (3, 15, 'Post content 3', '2022-07-28');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (4, 9, 'Post content 4', '2020-10-30');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (5, 6, 'Post content 5', '2022-09-14');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (6, 13, 'Post content 6', '2021-01-05');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (7, 10, 'Post content 7', '2022-03-31');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (8, 17, 'Post content 8', '2023-08-13');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (9, 2, 'Post content 9', '2021-05-29');
INSERT INTO Post (PostID, UserID, PostContent, PostDate) VALUES (10, 15, 'Post content 10', '2023-07-09');

INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (1, 16, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (2, 16, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (3, 17, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (4, 7, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (5, 2, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (6, 11, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (7, 20, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (8, 14, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (9, 12, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (10, 5, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (11, 6, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (12, 8, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (13, 5, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (14, 20, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (15, 13, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (16, 20, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (17, 7, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (18, 16, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (19, 13, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (20, 14, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (21, 4, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (22, 12, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (23, 16, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (24, 19, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (25, 5, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (26, 20, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (27, 4, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (28, 5, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (29, 18, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (30, 4, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (31, 14, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (32, 9, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (33, 19, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (34, 1, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (35, 15, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (36, 20, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (37, 3, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (38, 4, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (39, 13, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (40, 4, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (41, 20, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (42, 5, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (43, 18, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (44, 13, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (45, 9, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (46, 2, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (47, 5, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (48, 10, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (49, 16, 1);
INSERT INTO [Like] (LikeID, UserID, PostID) VALUES (50, 8, 1);

INSERT INTO ShareOption (ShareID, UserID, PostID) VALUES (1, 10, 26);
INSERT INTO ShareOption (ShareID, UserID, PostID) VALUES (2, 7, 11);
INSERT INTO ShareOption (ShareID, UserID, PostID) VALUES (3, 8, 4);
INSERT INTO ShareOption (ShareID, UserID, PostID) VALUES (4, 10, 29);
INSERT INTO ShareOption (ShareID, UserID, PostID) VALUES (5, 8, 22);
INSERT INTO [Group] (GroupID, GroupName, GroupDescription) VALUES (1, 'Group 1', 'Description 1');
INSERT INTO [Group] (GroupID, GroupName, GroupDescription) VALUES (2, 'Group 2', 'Description 2');
INSERT INTO [Group] (GroupID, GroupName, GroupDescription) VALUES (3, 'Group 3', 'Description 3');
INSERT INTO UserGroupRelation (GroupID, UserID) VALUES (3, 1);
INSERT INTO UserGroupRelation (GroupID, UserID) VALUES (2, 2);
INSERT INTO UserGroupRelation (GroupID, UserID) VALUES (1, 3);
INSERT INTO UserGroupRelation (GroupID, UserID) VALUES (2, 4);
INSERT INTO UserGroupRelation (GroupID, UserID) VALUES (1, 5);

INSERT INTO Notification (NotificationID, ReceiverID, NotificationType) VALUES (1, 2, 'FriendRequest');
INSERT INTO Event (EventID, UserID, EventName, EventDate, EventPlace, EventDescription) VALUES (1, 14, 'Event 1', '2018-07-15', 'Place 1', 'Description 1');
INSERT INTO Event (EventID, UserID, EventName, EventDate, EventPlace, EventDescription) VALUES (2, 8, 'Event 2', '2003-07-16', 'Place 2', 'Description 2');
INSERT INTO Event (EventID, UserID, EventName, EventDate, EventPlace, EventDescription) VALUES (3, 13, 'Event 3', '2007-12-23', 'Place 3', 'Description 3');
INSERT INTO Event (EventID, UserID, EventName, EventDate, EventPlace, EventDescription) VALUES (4, 13, 'Event 4', '2015-04-25', 'Place 4', 'Description 4');
INSERT INTO Event (EventID, UserID, EventName, EventDate, EventPlace, EventDescription) VALUES (5, 1, 'Event 5', '2022-07-09', 'Place 5', 'Description 5');
INSERT INTO Message (MessageID, SenderID, RecipientID, MessageContent) VALUES (1, 15, 3, 'Message 1');
INSERT INTO Message (MessageID, SenderID, RecipientID, MessageContent) VALUES (2, 1, 3, 'Message 2');
INSERT INTO Message (MessageID, SenderID, RecipientID, MessageContent) VALUES (3, 1, 3, 'Message 3');


-- 1. Posts with >50 likes by users starting with 'u'
SELECT [User].UserName AS PostedBy, Post.PostContent,
    (SELECT COUNT(*) FROM [Like] WHERE [Like].PostID = Post.PostID) AS NumberOfLikes
FROM Post
INNER JOIN [User] ON Post.UserID = [User].UserID
WHERE (SELECT COUNT(*) FROM [Like] WHERE [Like].PostID = Post.PostID) > 50
    AND [User].UserName LIKE 'u%'
ORDER BY NumberOfLikes DESC;

-- 2. Group members that never shared a post
SELECT [User].UserName AS GroupMembers
FROM [Group]
INNER JOIN UserGroupRelation ON [Group].GroupID = UserGroupRelation.GroupID
INNER JOIN [User] ON UserGroupRelation.UserID = [User].UserID
LEFT JOIN ShareOption ON [User].UserID = ShareOption.UserID
WHERE ShareOption.UserID IS NULL;

-- 3. Usernames and number of posts they liked, descending
SELECT 
    [User].UserName,
    COUNT(*) AS NumberOfPostsLiked
FROM [User]
INNER JOIN [Like] ON [User].UserID = [Like].UserID
INNER JOIN Post ON [Like].PostID = Post.PostID
GROUP BY [User].UserName
ORDER BY COUNT(*) DESC;

-- 4. Receiver names starting with 'S' and ending with 'r' who got friend request
SELECT *
FROM Notification
INNER JOIN [User] ON Notification.ReceiverID = [User].UserID
WHERE NotificationType = 'FriendRequest'
  AND [User].UserName LIKE 'S%r';

-- 5. Users who registered after Jan 1, 2001 and liked at least 20 posts
SELECT [User].*
FROM [User]
INNER JOIN [Like] ON [User].UserID = [Like].UserID
WHERE [User].RegistrationDate > '2001-01-01'
GROUP BY [User].UserID, [User].UserName, [User].Email, [User].Password, [User].RegistrationDate
HAVING COUNT(DISTINCT [Like].PostID) >= 20;

-- 6. Users living in Beirut
SELECT [User].*
FROM [User]
INNER JOIN Profile ON [User].UserID = Profile.UserID
WHERE Profile.Location = 'beirut';

-- 7. Usernames and messages sent to users whose names start with 'm'
SELECT [User].UserName, COUNT(*) AS NumberOfMessages
FROM [User]
INNER JOIN Message ON [User].UserID = Message.SenderID
INNER JOIN [User] AS Recipient ON Message.RecipientID = Recipient.UserID
WHERE Recipient.UserName LIKE 'm%'
GROUP BY [User].UserName
ORDER BY COUNT(*) ASC;

-- 8. List all posts that have never been liked
SELECT Post.*
FROM Post
LEFT JOIN [Like] ON Post.PostID = [Like].PostID
WHERE [Like].PostID IS NULL;