function [c,cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,zeroCounter,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer] = ...
    loadButton(c,cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,zeroCounter,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer)
% This function loads every card button in the hand.

% Load every variable. Need this not only for this script, but also to put
% into the next turn which gets loaded.

switch playerHands(1,c) % c is the corresponding number in the hand. The hand is shown by the first row.
        case 0 % If this card is 0
            zeroCounter = zeroCounter + 1; % Save that there is a zero in the hand
    otherwise % For every other card
            card = num2str(playerHands(1,c)); % Save the card as a string in the variable card
            cardstr = str2num(convertCharsToStrings(card)); % Convert from character array to string
            
            if currentCard == 555 && str2num(card(1)) == colour 
                % If the current card is the change colour card, and the
                % first digit of the card is the same as the current
                % colour
                OnOff = "on"; % Then allow this card to be played

            elseif currentCard == 666 && str2num(card(1)) == colour
                OnOff = "on";
                % If the chosen colour of the wildcard is the same as the
                % colour on the card, allow this card to be played as well.

            elseif card(1) == currentCardStr(1) || ((playerHands(1,c)-(str2num(card(1)))*100)) == (currentCard - ...
                    (str2num(currentCardStr(1))*100)) || playerHands(1,c) == 666 || playerHands(1,c) == 555
                % This basically checks if the last two digits of the
                % number on the card are the same as the current card, then
                % allow the card to be played. This means the number is the
                % same. It also checks if the colour is the same, or the
                % first digit on the card is the same. If that is true,
                % then allow the card to be played.
                OnOff = "on";

            else
                % If none of the criteria apply, don't allow the card to be
                % played. Grey it out.
                OnOff = "off";
            end

        image = imread("cardIcons\" + num2str(playerHands(1,c)) + ".jpg"); % Load the image file of the card 

        cardButton = uicontrol("Style","pushbutton","Position", [10+20*(c-zeroCounter), 10, 60, 92],"CData",image,Enable=OnOff,UserData=c); 
        cardButton.Callback = @(~,~) confirm(); 
        % Set position so the all the cards are in a order where they can
        % all be seen, but also saves space. Set a callback to confirm that
        % this card is the one that wants to be played. 
end

    function confirm(~,~)
        % This function confirms the card wants to be played, and proceeds
        % based on the input.

        confirmOutcome = questdlg("Are you sure you want to choose this card","Confirm","Yes","No","Yes"); % Ask player if they want to play this card.
        if confirmOutcome == "Yes" % If they say yes (If they click the yes button)
            currentCard = playerHands(1,c); % Set the card they chose to the current card in play (for the next turn)
            currentCardStr = num2str(currentCard); % Save that cards number as a string for later use.
            colour = 0; % Set the colour to zero, just in case the previous card was a colour change.

            cardsLocation = 1; 
            % Set the value of this random variable to 1 temporarily. This
            % code will randomly generate locations in the array with all
            % the cards. It will check to see if they spot is empty (= 0)
            % or has a card in it (~=0). It does this while the random
            % value is not equal to zero, and stops when it is equal to
            % zero.

            while cardsLocation ~= 0 % While the location is not zero
                m = randi(sizeCards(1)); % Generate random number for the row
                n = randi(sizeCards(2)); % Generate random number for the column (This generates coordinates)
                if cards(m,n) == 0 % If the randomly selected card is zero
                    cards(m,n) = currentCard; 
                    % Set that spot to the current card that was played in
                    % the hand. This makes it so that card can be chosen
                    % again randomly when someone picks up a card, and
                    % isn't just discarded.

                    cardsLocation = 0; % Set location to zero to show that a card has been found
                end
            end           
            
             if (str2num(currentCardStr(2))*10)+str2num(currentCardStr(3)) == 11 
                 % Check if the last two digits were 11 (reverse)
                 % If it was reverse, set reverse to false. If it wasn't
                 % reverse, set reverse to true.

                switch reverse
                    case 0
                        reverse = 1;
                    case 1
                        reverse = 0;
                end

             elseif (str2num(currentCardStr(2))*10)+str2num(currentCardStr(3)) == 10
                 % Check if the last two digits were 10 (skip)
                 skip = 1; % Set skip to true.

             elseif (str2num(currentCardStr(2))*10)+str2num(currentCardStr(3)) == 12
                % Check if the last two values were 12 (+2)
                 pickUpTrue = 1; % Set +2 to true

             elseif currentCardStr(1) == '5'
                 % If first digit was 5, then it can only mean it was a
                 % change colour wild card. Generate a list to ask the
                 % player to select colour, and save that data in colour.
                 % Each colour is assigned to a number, the same numbers as
                 % the digits saved for the numbers (1 = yellow, 2 = red,
                 % etc)

                colour = listdlg("PromptString",'Select a colour',"ListString",{'Yellow','Red','Blue','Green'},"Name","Colour Select","SelectionMode","single");
                % Prompt is "Select a colour", list contains all the
                % colours, the name is "Colour Select", and selection mode
                % sets it to only pick one.

            elseif currentCardStr(1) == '6'
                % This case can only be +4. Select a colour using the same
                % code as before, and set pickUpTrue to 2, indicating a
                % pick up four.

                colour = listdlg("PromptString",'Select a colour',"ListString",{'Yellow','Red','Blue','Green'},"Name","Colour Select","SelectionMode","single");
                pickUpTrue = 2;
             end

        playerHands(1,c) = 0; % Set that card in the hand to zero, so it knows that card has already been played and is now empty.
        
        % Do all processes to load next player. Close current screens,
        % change player to next player, load next turn, etc.
        close all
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

        uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer)))
        nextTurn(cards,numPlayers,playerHands,currentCard,sizePlayerHands,reverse,sizeCards,pickUpTrue,colour,skip,currentPlayer);
        
        end

end
end