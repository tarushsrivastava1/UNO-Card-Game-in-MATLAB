% ALL CARDS
Cards = []; % Generate empty array for the cards

for rowCards = 1:8 % Number of rows (4 colours times 2)
    Cards = [Cards;0:13]; % Number of columns (10 number cards + 3 special cards)
    for colCards = 1:14
        if rowCards < 5 && colCards < 14 % Assign a colour to first four rows (1 is a colour, 2 is a colour, etc)
            Cards(rowCards,colCards) = Cards(rowCards,colCards) + (rowCards * 100);
        elseif rowCards > 4 && colCards < 14 
            Cards(rowCards,colCards) = Cards(rowCards,colCards) + ((rowCards-4) * 100);
        elseif rowCards < 5 % Assign some wild cards
            Cards(rowCards,colCards) = 500;
        elseif rowCards > 4    
            Cards(rowCards,colCards) = 600;
            Cards(rowCards,1) = 0;
        end
    end
end

% PLAYER HAND
PlayerHands = [];  % Set empty matrix for all the hands of the players
Hand = []; 

numPlayers = input("How many players are playing? "); % Ask how many players are playing
if numPlayers < 1 % If not enough players, % ask again
    fprintf("Who are you going to play with? Yourself? Start again.")
else
    for p = 1:numPlayers
        while length(Hand) < 7
            c = randi(8); % Generate coordinates 
            j = randi(14); % Generate coordinates
            if Cards(c,j) == 0 % If coordinate is 0, regenerate
                continue
            else
                Hand = [Hand, Cards(c,j)]; % Add card to hand
                Cards(c,j) = 0; % Set card to zero
            end
        end
        PlayerHands = [PlayerHands;Hand]; % Add hand to all hands
        Hand = [];
    end
end

disp(PlayerHands)
disp(Cards)