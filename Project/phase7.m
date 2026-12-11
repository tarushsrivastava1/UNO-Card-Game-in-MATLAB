function [cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,c,currentPlayer] = ...
    nextTurn(cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer)
% Load next turn

%disp(playerHands)
tempHold = playerHands(1,:); % Save first row
for q = 1:sizePlayerHands(1)-1 % Go through every row except last
    playerHands(q,:) = playerHands(q+1,:); % Move every row up one
end
playerHands(sizePlayerHands(1),:) = tempHold; % Set last row to first row.
%disp(playerHands)

% MAIN SCREEN
screenSize = get(groot,"ScreenSize"); % Set screen size. This will be used to scale the game screen relatively.
screenPos = [screenSize(3)*0.25, screenSize(4)*0.25, screenSize(3)*0.5, screenSize(4)*0.5];

if numPlayers > 4 % Make the screen bigger for players more than 4
    screenPos = [screenSize(3)*0.25,screenSize(4)*0.25-46*(numPlayers-4),...
        screenSize(3)*0.5,screenSize(4)*0.5+92*(numPlayers-4)];
end

screen = figure("Color",[0.25, 0.25, 0.25], "Name","UNO!", "Position", screenPos,'MenuBar','none',...
    'Pointer','hand',NumberTitle='off'); 
% Load screen. Colour is grey, name is "UNO!", position is saved in
% variable above, no menu bar, the pointer is hand, and it doesn't have the
% figure number title.

zeroCounter = 0; % Resetting value to zero.
for c = 1:length(playerHands) % For number of cards in hand   
    
    switch playerHands(1,c) % Check the value of the card
        
        case 0 % If it is zero, add one to the zero counter and continue with the loop
            zeroCounter = zeroCounter + 1;
            continue

        otherwise % If it has a value
            card = num2str(playerHands(1,c)); % Save the string of that value to card
            cardstr = str2num(convertCharsToStrings(card)); % Convert that character array to a proper string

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
                % If these conditions are not met, grey out the card
                OnOff = "off";
            end
        
        image = imread("cardIcons\" + num2str(playerHands(1,c)) + ".jpg"); % Load the image of the card
        disp(playerHands(1,c)) % Check to see if the card is correct (test)

        cardButton = uicontrol("Style","pushbutton","Position", [10+20*(c-zeroCounter), 10, 60, 92],"CData",image,Enable=OnOff,UserData=c); 
        % Load button, set the control to pusbutton to make it a button.
        % Position is set so each card can be seen but is still efficiently
        % spaced. The photo is image.

        cardButton.Callback = @(~,~) confirm(); % Callback is confirm function later in the script.

     end

    switch c 
        case length(playerHands) % Once c is at the last value, set zeroCounter to zero.
            zeroCounter = 0;
    end
end

for d_1 = 1:numPlayers-1 % Select row in playerHands. The number of rows is the same as number of players. Minus one to exclude current player.
    for d = 1:sizePlayerHands(2) % Select column
        image = imread("cardIcons\Back.jpg"); % Display back of card
        uicontrol("Style","pushbutton","Position", [20+10*d, 10+102*d_1, 60, 92],"CData",image)
        % Load the number of cards each player has
    end
end

imageCurrentCard = imread("cardIcons\" + num2str(currentCard) + ".jpg"); % Load image of current card
uicontrol(uicontrol("Style","pushbutton","Position", [screenPos(3)*0.75, screenPos(4)*0.3, 60, 92],"CData",imageCurrentCard)) % Display current card
uicontrol(uicontrol("Style","pushbutton","Position", [screenPos(3)*0.75, screenPos(4)*0.55, 60, 92],"CData",imread("cardIcons\Back.jpg"),"Callback",@confirm))
% Display button to pick up another card.

function confirm(~,~)
    % This function confirms a button has been clicked.
disp(cardButton.UserData) % Display that the card clicked loads the desired value of the card (test)


confirmOutcome = questdlg("Are you sure you want to choose this card","Confirm","Yes","No","Yes");
% Check if the player wants to play this card.
if confirmOutcome == "Yes"
    % If they say yes
    currentPlayer = currentPlayer+1; % Change current player to next player
    currentCard = playerHands(1,c); % Change current card to card that was played
    disp(playerHands(1,c)) % Check this (test)
    
    close all % Close everything to load next turn

    uiwait(msgbox("Are you ready for your turn Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer)))
    % Check if next player is ready

    nextTurn(cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer)
    % Load next player
end

end
end