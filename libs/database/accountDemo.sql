-- Insert a test Moderator account
INSERT INTO Accounts (Username, Password, Role) 
VALUES ('mod_lumine', 'password123', 'Moderator');

-- Insert a test Viewer account
INSERT INTO Accounts (Username, Password, Role) 
VALUES ('viewer_aether', 'password123', 'Viewer');