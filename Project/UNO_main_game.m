clear all 
clc
start = input("Welcome to UNO! " + ...
    "\nThe game is simple. You will be shown cards. Those are your cards. The card on the right facing up is the card in play. " + ...
    "\npick a card that is the same colour or number, or use your wildcards! The face down card above that is the pile of cards" + ...
    "\nyou take from when you run out of cards to play. The cards above yours are the hands of the other players. Take turns and " + ...
    "\npass around the device you are playing on." + ...
    "\n\nAre you ready to start? (Yes or No) ", "s");

switch upper(start) % To reduce case sensitivity
    case "YES"
        fprintf("\nLet's begin!\n")
    case "NO"
        return % End program if not ready
    otherwise
        return % End program if input is something else
end

% ALL CARDS
cards = []; % Start with an empty array. This will encase all the cards.

for rowCards = 1:8 % Create 8 rows of cards, 2 per colour since two copies of each card
    cards = [cards;0:13]; 
    % Each colour contains numbers 0-9, and skip, +2 and reverse. 
    % The 13th column is for wildcard, since there are 8 in each deck.
    
    for colCards = 1:14 % For each column
        
        if rowCards < 5 && colCards < 14 % For top half of array
            cards(rowCards,colCards) = cards(rowCards,colCards) + (rowCards * 100); % Add 100 x row number, each row representing a different colour.
        
        elseif rowCards > 4 && colCards < 14
            cards(rowCards,colCards) = cards(rowCards,colCards) + ((rowCards-4) * 100); % Done again to double the cards
        
        elseif rowCards < 5
            cards(rowCards,colCards) = 555; % Wild card, unique case, done manually
        
        elseif rowCards > 4    
            cards(rowCards,colCards) = 666; % Wild card again
            cards(rowCards,1) = 0; % Four spaces left over, assigning them to 0 because wont be used.
        end
    end
end

% The first digit of the three digit number represents the colour. The last
% two digits represents the number value, unless there is a second digit of 1.
% e.g. 203 represents a red 3, 2 representing red and 03 representing the
% number value of 3. 10 as the last two digits represents skip, 11 reverse,
% and 12 +2. 555 is colour change and 666 is +4.

sizeCards = size(cards); % Size encased in vector for later use

% GUI
numPlayers = 0; % Initialise value for number of players.
% Minimum number of players is 2 because need someone to play against.
% Maximum is 7 because that is what fit on screen the best.
while numPlayers < 2 || numPlayers > 7 
    prompt = "Welcome to UNO! How many players are playing? (Max 7)"; % Message in input dialogue box.
    dlgTitle = "UNO!"; % Title of input dialogue box.

    selectPlayers = (inputdlg(prompt,dlgTitle)); % A dialogue box is produced to receive user input.
    numPlayers = str2num(selectPlayers{1});  % Output is a string so must be converted to a number.

    if numPlayers < 2
        uiwait(msgbox("Who are you going to play with? Yourself? Start again.")) % Make sure user picks value more than 2
        continue
    elseif numPlayers > 7
        uiwait(msgbox("Please pick a number less than 8.")) % Make sure user picks value less than 8.
        continue
    else
        break % Otherwise, continue
    end
end

% PLAYER HAND
playerHands = []; % This vector will house all the hands of each player
hand = []; % Temporarily stores the hand formed

for p = 1:numPlayers % Each player needs a hand, so looped that number of times. Temporary variable p is used to keep it concise.
    while length(hand) < 7 % Each player gets 7 cards, so while loop continues while there aren't 7 cards.
        i = randi(sizeCards(1)); % Select random value of rows
        j = randi(sizeCards(2)); % Select random value of columns (forms a coordinate in the array)
        if cards(i,j) == 0 % If this value has already been chosen, choose again.
            continue
        else
            hand = [hand, cards(i,j)]; % If this value hasn't been chosen, put it in hand
            cards(i,j) = 0; % Make that value now equal to zero, showing it has been used.
        end
    end
    playerHands = [playerHands;hand]; % Once the hand is complete, add it as a seperate row to the array containing all the player hands.
    hand = []; % Clear this every iteration of the loop to make it reusable.
end
sizePlayerHands = size(playerHands); % Size encased in vector for later use.

% MAIN FUNCTIONALITY
currentCard = 0; % Set current card to blank
currentPlayer = 1;
while currentCard == 0 % While the card is blank, generate a random value for the card from the array containing all the cards
    m = randi(sizeCards(1)); % Random row value
    n = randi(sizeCards(2)); % Random column value (forms a coordinate in the array)
    switch cards(m,n)
        case 555 % If the card selected is a wild card, select again, can't start on a wild card.
            continue
        case 666
            continue
        otherwise
            currentCard = cards(m,n); % If the randomly selected card is valid, assign it to the current card.
            currentCardStr = num2str(currentCard); % Convert it to a string as well for later use.
            cards(m,n) = 0; % Make sure that card in the matrix containing all the cards has been set to zero to show it has been used.
    end
end

reverse = 0; % The order isn't in reverse
pickUpTrue = 0; % No one needs to pick up cards yet
colour = 0; % There is no colour change
skip = 0; % No one is being skipped

nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer);
% Load next turn function, which will load on every turn. Carry over all
% the variables, they will all be used.