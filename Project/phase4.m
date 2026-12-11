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
sizeCards = size(Cards); % Save size of the cards

% GUI
numPlayers = 0; % Set number of players to 0
while numPlayers < 1 % While there are no players
    prompt = "Welcome to UNO! How many players are playing? (Max 7)";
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
PlayerHands = []; % Set empty matrix for all the hands of the players
Hand = []; % Set empty vector for a temporary storage for each hand.

for p = 1:numPlayers % For each player
    while length(Hand) < 7 % While they don't have 7 cards
        i = randi(sizeCards(1)); % Generate random value for rows
        j = randi(sizeCards(2)); % Generate random value for columns (coordinates)
        if Cards(i,j) == 0 % If that coordinate is equal to zero, generate again
            continue
        else
            Hand = [Hand, Cards(i,j)]; % Otherwise, add that card to the hand and make that coordinate equal to zero
            Cards(i,j) = 0;
        end
    end
    PlayerHands = [PlayerHands;Hand]; % Once 7 cards have been selected, add that hand to all the hands matrix
    Hand = []; % Set that vector to empty to reuse
end
sizePlayerHands = size(PlayerHands); % Save size of that matrix

disp(PlayerHands) % Test 
disp(Cards) % Test

% MAIN FUNCTIONALITY
CurrentCard = 0; % Set current card to 0

while CurrentCard == 0 % While there isnt a current card
    m = randi(sizeCards(1)); % Generate a new card using same method before
    n = randi(sizeCards(2));
    if Cards(m,n) == 500 || Cards(m,n) == 600 % If wild card, regenerate. Can't start on a wild card.
        continue
    else
        CurrentCard = Cards(m,n); % If a card is suitable, set it to current card.
        CurrentCardStr = num2str(CurrentCard);
        Cards(m,n) = 0; % Set that coordinate to 0 so it doesn't get selected again
    end
    
end
disp(CurrentCard) % Test


% MAIN SCREEN

ScreenSize = get(groot,"ScreenSize"); % Get screen size to scale game screen
ScreenPos = [ScreenSize(3)*0.25, ScreenSize(4)*0.25, ScreenSize(3)*0.5, ScreenSize(4)*0.5];

if numPlayers > 4 % If player size is more than four then scale to make it larger
    ScreenPos = [ScreenSize(3)*0.25,ScreenSize(4)*0.25-46*(numPlayers-4),...
        ScreenSize(3)*0.5,ScreenSize(4)*0.5+92*(numPlayers-4)];
end

screen = figure("Color",[0.25, 0.25, 0.25], "Name","UNO!", "Position", ScreenPos,'MenuBar','none',...
    'Pointer','hand',NumberTitle='off');
% Generate a figure with all the elements

for c = 1:length(PlayerHands) % Generate a button for each card in the hand
    card = num2str(PlayerHands(1,c));
    cardstr = str2num(convertCharsToStrings(card));

    if card(1) == CurrentCardStr(1) || ((PlayerHands(1,c)-(str2num(card(1)))*100)) == (CurrentCard - (str2num(CurrentCardStr(1))*100))...
            || PlayerHands(1,c) == 600 || PlayerHands(1,c) == 500
        OnOff = "on"; % If the card is playable, turn it on
    else
        OnOff = "off"; % If unplayable, turn it off
    end
    image = imread("CardIcons\" + num2str(PlayerHands(1,c)) + ".jpg"); % Get picture of the card from the files
    cardButton = uicontrol("Style","pushbutton","Position", [10+20*c, 10, 60, 92],"CData",image,Enable=OnOff);  % Generate button
end

for d_1 = 1:numPlayers-1 % Generate coordinates for the other cards in the player hands
    for d = 1:sizePlayerHands(2) 
        image = imread("CardIcons\Back.jpg"); % Load the back of an uno card
        uicontrol("Style","pushbutton","Position", [20+10*d, 10+102*d_1, 60, 92],"CData",image) % Display that as a button to show the other players playing
    end
end

imageCurrentCard = imread("CardIcons\" + num2str(CurrentCard) + ".jpg"); % Load image of current card
uicontrol(uicontrol("Style","pushbutton","Position", [ScreenPos(3)*0.75, ScreenPos(4)*0.3, 60, 92],"CData",imageCurrentCard)) % Display current card
uicontrol(uicontrol("Style","pushbutton","Position", [ScreenPos(3)*0.75, ScreenPos(4)*0.55, 60, 92],"CData",imread("CardIcons\Back.jpg"))) % Display draw card

