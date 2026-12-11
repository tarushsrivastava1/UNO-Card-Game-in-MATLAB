clear all

% ALL CARDS
Cards = [];  % Generate empty array for the cards

for rowCards = 1:8 % Number of rows (4 colours times 2)
    Cards = [Cards;0:13]; % Number of columns (10 number cards + 3 special cards)
    for colCards = 1:14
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
while numPlayers < 1
    prompt = "Welcome to UNO! How many players are playing?";
    dlgtitle = "UNO!";
    
    selectPlayers = (inputdlg(prompt,dlgtitle));
    numPlayers = str2num(selectPlayers{1});  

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
        if Cards(c,j) == 0
            continue
        else
            Hand = [Hand, Cards(c,j)]; % Add card to hand
            Cards(c,j) = 0; % Set value to unselectable
        end
    end
    PlayerHands = [PlayerHands;Hand]; % Add hand to all hands
    Hand = []; 
end

disp(PlayerHands) % Tests
%disp(Cards)

% MAIN SCREEN
screen = figure("Color",[1 0.6 0.25], "Name","UNO!", "Units", "normalized", "Position", [0.25, 0.25, 0.5, 0.5],'MenuBar','none', 'Pointer','hand',NumberTitle='off');
% Load a screen with an orange colour, a name and positioned in the middle
% of the screen.

sizePlayerHands = size(PlayerHands);
for d_1 = 1:numPlayers-1
    for d = 1:sizePlayerHands(2)
        image = imread("CardIcons\Back.jpg");
        uicontrol("Style","pushbutton","Position", [20+10*d, 450-102*d_1, 60, 92],"CData",image)
    end
    % Generate all the cards that are in the hands, except for the current
    % player
end

for c = 1:length(PlayerHands)
    % Generate the buttons for the current player's hand
    image = imread("CardIcons\" + num2str(PlayerHands(c)) + ".jpg");
    %uicontrol("Style","pushbutton","Position", [20+20*c, 10, 60, 92],"CData",image)
    uicontrol("Style","pushbutton","Position", [10+20*c, 10, 60, 92],"CData",image)
end

disp(sizePlayerHands)