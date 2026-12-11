function [cards,numPlayers,playerHands,currentCard,sizePlayerHands,c,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer] = ...
    nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer)
% This function loads the next turn each time it is called.

% The function contains all the variables, because they will all be used.
% This function contains the main functionality of the code.

sizePlayerHands = size(playerHands); % Make sure the size is updated every turn
currentCardStr = num2str(currentCard); % Make sure the string is converted every turn

if reverse == 0 % Check if order is reversed or not
        tempHold = playerHands(1,:); % Temporarily save the value of last hand. Going to move this to the last spot because this turn was just played.
        for q = 1:sizePlayerHands(1)-1 % Every other slot is moved one up, every player gets one closer to their turn. 
            playerHands(q,:) = playerHands(q+1,:); % Each slot gets the hand after it. Exclude last one because there is no slot after that
        end
            playerHands(sizePlayerHands(1),:) = tempHold; % Fill last slot
        clear q % Clear variable 
        
elseif reverse == 1
        tempHold = playerHands(sizePlayerHands(1),:); % Since order is reversed, the last hand must be saved instead of first hand
        for q = sizePlayerHands(2):-1:2 % Order is reversed so goes from larger to smaller
            playerHands(q,:) = playerHands(q-1,:); % Exclude first hand, since no hand smaller than that
        end
        playerHands(1,:) = tempHold; % Fill first slot
        clear q
end

% MAIN SCREEN
screenSize = get(groot,"ScreenSize");
screenPos = [screenSize(3)*0.25, screenSize(4)*0.25, screenSize(3)*0.5, screenSize(4)*0.5];
% Get the screen size so it works for different screen sizes for different
% laptops. Use the position relative to the laptop screen. The order of the
% matrix is x position, y position, x size, y size

if numPlayers > 4 % Change size for more than 4 players to fit them all in. Change size by a factor.
    screenPos = [screenSize(3)*0.25,screenSize(4)*0.25-46*(numPlayers-4),...
        screenSize(3)*0.5,screenSize(4)*0.5+92*(numPlayers-4)];
end

screen = figure("Color",[0.25, 0.25, 0.25], "Name","UNO!", "Position", screenPos,'MenuBar','none',...
    'Pointer','hand',NumberTitle='off');
% Function to load screen. Set colour to grey. Set name to "UNO!". Use
% position defined before. No Menubar, set mouse pointer to hand, and no
% figure title.

zeroCounter = 0; % Saving for later use
for c = 1:sizePlayerHands(2) %  For number of cards in hand, generate each card
    loadButton(c,cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,zeroCounter,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer);
    % Run function loadButton, and send every variable through, these will
    % all need to be used, and if not, need to be transfered over to the
    % looping nextTurn.

end
clear c % Clear variable


for e = 2:numPlayers % Select row in playerHands. The number of rows is the same as number of players. Minus one to exclude current player.
    for d = 1:sizePlayerHands(2) % Select column
        switch playerHands(e,d) % Check coordinate
            case 0 % If the selected card is zero
                continue % Dont load it
            otherwise
                image = imread("cardIcons\Back.jpg"); % Display the back of the card to show they have a card
                uicontrol("Style","pushbutton","Position", [20+10*(d), 10+102*(e-1), 60, 92],"CData",image) 
        end
        % Load the number of cards each player has
    end
end

%image = imread("cardIcons\Back.jpg"); % Load image file of backside of card
%for d = 2:numPlayers % For every other player, load a card to show how many other players are playing
%    uicontrol("Style","pushbutton","Position", [30, 10+102*(d-1), 60, 92],"CData",image)
%    % Set it to button, best ui for this code. Can assign an image to it.
%end

imageCurrentCard = imread("cardIcons\" + num2str(currentCard) + ".jpg"); % Load the image file of the current card in play
uicontrol(uicontrol("Style","pushbutton","Position", [screenPos(3)*0.75, screenPos(4)*0.3, 60, 92],"CData",imageCurrentCard))
% Load the current card. Set the button to have no callback as clicking
% this will not do anything. It is just for display.

newCardButton = uicontrol(uicontrol("Style","pushbutton","Position", [screenPos(3)*0.75, screenPos(4)*0.55, 60, 92],"CData",imread("cardIcons\Back.jpg")));
newCardButton.Callback = @(~,~) newCard();
% Load button to pick up new card. Callback is function newCard, which is
% defined in this file. Not its own file as this was easier to call, and it
% does not need to be called anywhere else.

if pickUpTrue == 1 % If last card was a pick up 2 card
    for a = 1:2 % Run twice
    [sizeCards,sizePlayerHands,playerHands,cards] = pickUp(sizeCards,sizePlayerHands,playerHands,cards); % Run pick up card script, load all the variables it produces.
    end
    uiwait(msgbox("You picked up 2 cards","+2")) % Print message to show player received two cards.
    pickUpTrue = 0; % Set to zero so next player doesn't pick up 2 cards.
    close all % Close everything to load next turn.

    if reverse == 1 
                if currentPlayer == 1 % If order reversed
                    currentPlayer = sizePlayerHands(1); % If last player was the first player and order is in reverse, set current player to the last player.
                else
                    currentPlayer = currentPlayer - 1; % Otherwise, set to the player before, e.g. player 4 then player 3 then player 2
                end
    elseif reverse == 0 % If order not reversed
                if currentPlayer == sizePlayerHands(1) % If current player is the last player in the hand
                    currentPlayer = 1; % Reset the loop and set to first player
                else
                    currentPlayer = currentPlayer + 1; % Otherwise, go to next player, e.g player 3 then player 4 then player 5
                end
    end
    
    uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer))) 
    % Confirm next player is ready. Also used to hide the cards from last player.
    nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer); % Load next player, next turn

elseif pickUpTrue == 2 % Pick up 4 cards
    for b = 1:4 % Run four times to pick up four cards
    [sizeCards,sizePlayerHands,playerHands,cards] = pickUp(sizeCards,sizePlayerHands,playerHands,cards); % Function to pick up card
    end
    uiwait(msgbox("You picked up 4 cards","+4")) % Inform player they picked up four cards
    pickUpTrue = 0; % Set to zero to make sure next player doesn't have to pick up four cards
    
    if reverse == 1 % Same script as before to select next player
        if currentPlayer == 1
            currentPlayer = sizePlayerHands(1);
        else
            currentPlayer = currentPlayer - 1;
        end
    elseif reverse == 0
        if currentPlayer == sizePlayerHands(1)
            currentPlayer = 1;
        else
            currentPlayer = currentPlayer + 1;
        end
    end

    close all % Same process as before to load next player
    uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer)))
    nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer);

elseif skip == 1 % If last card played was a skip card
    uiwait(msgbox("You were skipped!","Skip")) % Inform player that they are skipped. Wait for their input before proceeding.
    skip = 0; % Set to zero so next player doesn't get skipped.
    close all % Close all to get ready for next turn.
    if reverse == 1 % Script to select next player
        if currentPlayer == 1
            currentPlayer = sizePlayerHands(1);
        else
            currentPlayer = currentPlayer - 1;
        end
    elseif reverse == 0
                if currentPlayer == sizePlayerHands(1)
                    currentPlayer = 1;
                else
                    currentPlayer = currentPlayer + 1;
                end
    end

    % Script to load next player
    uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer)))
    nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer);
end

% Check to see if current player's hand is empty (equal to a full row of
% zeroes)
% If yes, then they are the winner
if playerHands(1,:) == zeros(1,sizePlayerHands(2))
    uiwait(msgbox("Player " + num2str(currentPlayer) + " wins!")) % Display winner
    return % End code
end


function newCard(~,~) 
% Function to load new card

confirmOutcome = questdlg("Are you sure you want to choose this card","Confirm","Yes","No","Yes"); % Confirm with player that they want to choose this card.
        if confirmOutcome == "Yes" % If they say yes
            [sizeCards,sizePlayerHands,playerHands,cards] = pickUp(sizeCards,sizePlayerHands,playerHands,cards); % Run script to pick up card
            
            close all % Close everything, ready for next turn

            % Set to next player
            if reverse == 1 
                if currentPlayer == 1
                    currentPlayer = sizePlayerHands(1);
                else
                    currentPlayer = currentPlayer - 1;
                end
            elseif reverse == 0
                if currentPlayer == sizePlayerHands(1)
                    currentPlayer = 1;
                else
                    currentPlayer = currentPlayer + 1;
                end
            end

            % Run next player script
            uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer)))
            nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer); 
        end
end
end
