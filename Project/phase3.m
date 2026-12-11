clear all

% ALL CARDS
Cards = []; % Generate empty array for the cards

for rowCards = 1:8 % Number of rows (4 colours times 2)
    Cards = [Cards;0:13]; % Number of columns (10 number cards + 3 special cards)
    for colCards = 1:14 % For each column
        if rowCards < 5 && colCards < 14 % Assign a colour to first four rows (1 is a colour, 2 is a colour, etc)
            Cards(rowCards,colCards) = Cards(rowCards,colCards) + (rowCards * 100);
        elseif rowCards > 4 && colCards < 14 % Assign colour to rest of the rows
            Cards(rowCards,colCards) = Cards(rowCards,colCards) + ((rowCards-4) * 100);
        elseif rowCards < 5 % Assign some wild cards
            Cards(rowCards,colCards) = 500;
        elseif rowCards > 4    
            Cards(rowCards,colCards) = 600;
            Cards(rowCards,1) = 0; % Some empty cells left over
        end
    end
end

% GUI
numPlayers = 0; % Set number of players to 0
while numPlayers < 1 % While there are no players
    prompt = "Welcome to UNO! How many players are playing?";
    dlgtitle = "UNO!";
    
    % Ask player how many players are playing
    selectPlayers = (inputdlg(prompt,dlgtitle));
    numPlayers = str2num(selectPlayers{1});  
    
    % If the number is insufficient, ask them again.
    if numPlayers < 1 
        uiwait(msgbox("Who are you going to play with? Yourself? Start again."))
        continue
    else
        break
    end
end

% PLAYER HAND
PlayerHands = [];  % Set empty matrix for all the hands of the players
Hand = []; % Set empty vector for a temporary storage for each hand.

for p = 1:numPlayers
    while length(Hand) < 7 % While they don't have 7 cards
        c = randi(8); % Generate random value for rows
        j = randi(14); % Generate random value for columns
        if Cards(c,j) == 0 % If that coordinate is equal to zero, generate again
            continue
        else
            Hand = [Hand, Cards(c,j)]; % Add that card to the hand
            Cards(c,j) = 0; % Set that coordinate to zero so it doesnt get reselected
        end
    end
    PlayerHands = [PlayerHands;Hand]; % Add the hand to all the hands
    Hand = []; % Clear the hand for reuse
end

disp(PlayerHands) % Test
disp(Cards) % Test

% MAIN SCREEN

ScreenSize = get(groot,"ScreenSize");
ScreenPos = [ScreenSize(3)*0.25, ScreenSize(4)*0.25, ScreenSize(3)*0.5, ScreenSize(4)*0.5];
% Get screensize to scale according to device screen

if numPlayers > 4 % If number of players is more than 4 then scale accordingly
    ScreenPos = [ScreenSize(3)*0.25,ScreenSize(4)*0.25-46*(numPlayers-4),ScreenSize(3)*0.5,ScreenSize(4)*0.5+92*(numPlayers-4)];
end

screen = figure("Color",[1 0.6 0.25], "Name","UNO!", "Position", ScreenPos,'MenuBar','none',...
    'Pointer','hand',NumberTitle='off');
% Load screen

for c = 1:length(PlayerHands)
    image = imread("CardIcons\" + num2str(PlayerHands(c)) + ".jpg");
    uicontrol("Style","pushbutton","Position", [10+20*c, 10, 60, 92],"CData",image)
    % Load all the cards in the hand. Load them side by side so they can
    % all be seen.
end

sizePlayerHands = size(PlayerHands);
% Load all the other cards in the other hands so they can be seen too.
for d_1 = 1:numPlayers-1
    for d = 1:sizePlayerHands(2)
        image = imread("CardIcons\Back.jpg");
        uicontrol("Style","pushbutton","Position", [20+10*d, 10+102*d_1, 60, 92],"CData",image)
    end
end

