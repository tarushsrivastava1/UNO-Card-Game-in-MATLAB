function [c,cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer,zeroCounter] = loadButton(c,cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer,zeroCounter)
% This function loads the buttons of each card in the hand
% Transport over all variables since they will be used and outputted.

switch playerHands(1,c) % Check the value of the current card
        case 0 % If the value is zero
            zeroCounter = zeroCounter + 1; % Save that there is another zero value in this hand.
            
        otherwise
            card = num2str(playerHands(1,c)); % Save that value as a string
            cardstr = str2num(convertCharsToStrings(card)); % Convert from character array to string

            if card(1) == currentCardStr(1) || ((playerHands(1,c)-(str2num(card(1)))*100)) == (currentCard - ...
                    (str2num(currentCardStr(1))*100)) || playerHands(1,c) == 600 || playerHands(1,c) == 500
                % This basically checks if the last two digits of the
                % number on the card are the same as the current card, then
                % allow the card to be played. This means the number is the
                % same. It also checks if the colour is the same, or the
                % first digit on the card is the same. If that is true,
                % then allow the card to be played.
                OnOff = "on";
            else
                % If none of these conditions are satisfied, turn off the
                % button
                OnOff = "off";
            end
        image = imread("cardIcons\" + num2str(playerHands(1,c)) + ".jpg"); % Load image file of the card.
        disp(playerHands(1,c)) % Check to see which card is expected (test)
        cardButton = uicontrol("Style","pushbutton","Position", [10+20*(c-zeroCounter), 10, 60, 92],"CData",image,Enable=OnOff,UserData=c);  % Load button
        cardButton.Callback = @(~,~) confirm(); % Set callback to confirm the click of the button, shown later in the script

end

    switch c % if c is the last value
        case length(playerHands)
            zeroCounter = 0; % set c to zero
    end




    function confirm(~,~)
        % Confirm card 

        disp(cardButton.UserData) % Display which card is being played (test)
        % That data was saved in the card's UserData.


        confirmOutcome = questdlg("Are you sure you want to choose this card","Confirm","Yes","No","Yes");
        % Confirm that the user wants to select this card.

        if confirmOutcome == "Yes"
        % If they do want to select the card

            currentPlayer = currentPlayer+1; % Set current player to the next player
            currentCard = playerHands(1,c); % Set current card to the chosen card
            disp(playerHands(1,c)) % Display the card to check if it is correct (test)
            
            close all % Close everything to open new turns
            uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer))) % Ask next player if ready
            nextTurn(cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer) % Load next player

        end

end
end