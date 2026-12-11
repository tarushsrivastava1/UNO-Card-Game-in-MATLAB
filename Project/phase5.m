clear all

% ALL CARDS
cards = []; % Initialise empty matrix to load all the cards in

for rowCards = 1:8 % 8 rows, 2 for each colour
    cards = [cards;0:13]; % 14 columns, 10 for each number, 4 for extra cards. This also sets a number to the cards
    for colCards = 1:14 
        if rowCards < 5 && colCards < 14 % For the first 4 rows, set a colour to the card. 
            cards(rowCards,colCards) = cards(rowCards,colCards) + (rowCards * 100);

        elseif rowCards > 4 && colCards < 14 % For the next 4 rows, set a colour to the card
            cards(rowCards,colCards) = cards(rowCards,colCards) + ((rowCards-4) * 100);
        
        elseif rowCards < 5 % Set 4 cards to wildcard 500
            cards(rowCards,colCards) = 500;
        
        elseif rowCards > 4 % Set 4 cards to wildcard 600
            cards(rowCards,colCards) = 600;
            cards(rowCards,1) = 0; % Four extra cells, assign zero to them since they wont be in use.
        end
    end
end
sizeCards = size(cards); % Save size of the array containing the total cards.

% GUI
numPlayers = 0; % Initialise variable for number of players.

while numPlayers < 2 || numPlayers > 7 % This is the range of players
    prompt = "Welcome to UNO! How many players are playing? (Max 7)";
    dlgTitle = "UNO!";

    selectPlayers = (inputdlg(prompt,dlgTitle)); % Send a message box asking how many players are playing.
    numPlayers = str2num(selectPlayers{1}); % Save that as a number from a string.

    if numPlayers < 2 % If only one player (or less, e.g. 0 or negative numbers), tell them to pick more than one player.
        uiwait(msgbox("Who are you going to play with? Yourself? Start again."))
        continue

    elseif numPlayers > 7 % If more  than 7 players, ask to pick again, too many players makes it hard to fit all the cards.
        uiwait(msgbox("Please pick a number less than 7."))
        continue
    else
        break
    end
end

% PLAYER HAND
playerHands = []; % Initialise empty matrix to house all the hands of the players
hand = []; % Initialise empty vector to house a hand of a player temporarily

for p = 1:numPlayers % For each player
    while length(hand) < 7 % While 7 cards haven't been chosen
        i = randi(sizeCards(1)); % Generate random row value
        j = randi(sizeCards(2)); % Generate random column value (this generates a coordinate)
        if cards(i,j) == 0 % Check if that coordinate is equal to zero
            continue % If it is then roll again
        else % If it isnt then add that card to the hand
            hand = [hand, cards(i,j)];
            cards(i,j) = 0; % Set that card in the big matrix to zero so it doesn't get selected again
        end
    end
    playerHands = [playerHands;hand]; % Once the 7 cards have been picked, add this vector to the playerHands matrix
    hand = []; % Empty this vector to use it again
end
sizePlayerHands = size(playerHands); % Save size of this matrix

%disp(PlayerHands) % Check to see if it works (test)
%disp(Cards) % Check to see if it works (test)

% MAIN FUNCTIONALITY
currentCard = 0; % Set current card to zero
currentPlayer = 1; % Set current player to 1

while currentCard == 0 % While there isn't a current card, generate one
    m = randi(sizeCards(1)); % Random value for rows
    n = randi(sizeCards(2)); % Random value for columns (this generates a coordinate)
    switch cards(m,n) % Check if the coordinate
        case 500 % Is a wild card
            continue % If yes, roll again, cannot start on a wild card
        case 600 % Is a wold card again
            continue
        otherwise % If not a wild card and not equal to zero, choose that card to be the current card
            currentCard = cards(m,n); % Set current card to the card in the corresponding coordinate
            currentCardStr = num2str(currentCard); % Save the string value of that card
            cards(m,n) = 0; % Set that coordinate to zero so it can't be chosen again
    end
end
%disp(CurrentCard) % Check to see if a card is generated (test)


nextTurn(cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer); % Load next turn 


