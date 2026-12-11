function [cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,c,currentPlayer] = ...
    nextTurn(cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer)
% This function loads the next turn

disp(playerHands) % Check to see if playerHands is changing correctly with every turn.

% Script to change player hand.
tempHold = playerHands(1,:);
for q = 1:sizePlayerHands(1)-1
    playerHands(q,:) = playerHands(q+1,:);
end
playerHands(sizePlayerHands(1),:) = tempHold;

disp(playerHands) % Check to see if it changed correctly.

% MAIN SCREEN
screenSize = get(groot,"ScreenSize");
screenPos = [screenSize(3)*0.25, screenSize(4)*0.25, screenSize(3)*0.5, screenSize(4)*0.5];
% Get the screen size so it works for different screen sizes for different
% laptops. Use the position relative to the laptop screen. The order of the
% matrix is x position, y position, x size, y size

if numPlayers > 4 % Check if number of players is larger than 4. If yes, then the size needs to be adjusted.
    screenPos = [screenSize(3)*0.25,screenSize(4)*0.25-46*(numPlayers-4),...
        screenSize(3)*0.5,screenSize(4)*0.5+92*(numPlayers-4)];
end

screen = figure("Color",[0.25, 0.25, 0.25], "Name","UNO!", "Position", screenPos,'MenuBar','none',...
    'Pointer','hand',NumberTitle='off');
% Load grey screen with the name UNO! and positioned in the middle of the
% screen.

zeroCounter = 0;
for c = 1:length(playerHands) % For each c value, generate a card
    switch playerHands(1,c)
        
        case 0 % If the value of the position is zero
            zeroCounter = zeroCounter + 1; % Save that there is a value zero here
            continue % Don't generate a card

        otherwise % If position has an actual value for a card
            card = num2str(playerHands(1,c)); % Save string of that card
            cardstr = str2num(convertCharsToStrings(card)); % Change character array to a string

            if card(1) == currentCardStr(1) || ((playerHands(1,c)-(str2num(card(1)))*100)) == (currentCard - ...
                    (str2num(currentCardStr(1))*100)) || playerHands(1,c) == 600 || playerHands(1,c) == 500
                % Checks for same colour or same number, or if current card
                % is a wildcard
                OnOff = "on"; % Turns that card on

            else
                % If none of that is true
                OnOff = "off"; % Turn the card off
            end
        image = imread("cardIcons\" + num2str(playerHands(1,c)) + ".jpg"); % Load that card's image
        cardButton = uicontrol("Style","pushbutton","Position", [10+20*(c-zeroCounter), 10, 60, 92],"CData",image,Enable=OnOff,UserData=playerHands(1,c)); 
        % Load a button for that card. Position them next to each other
        cardButton.Callback = @(~,~) confirm(); % This is for the functionality of the card
     end

    switch c 
        case length(playerHands) % Once c hits the last value, reset the counter.
            zeroCounter = 0;
    end
end

for d_1 = 1:numPlayers-1 % Number of rows in player hands
    for d = 1:sizePlayerHands(2) % Number of columns, generates coordinates.
        image = imread("cardIcons\Back.jpg"); 
        uicontrol("Style","pushbutton","Position", [20+10*d, 10+102*d_1, 60, 92],"CData",image) % Load an image for every other card for every other hand.
    end
end

imageCurrentCard = imread("cardIcons\" + num2str(currentCard) + ".jpg"); % Load image of current card
uicontrol(uicontrol("Style","pushbutton","Position", [screenPos(3)*0.75, screenPos(4)*0.3, 60, 92],"CData",imageCurrentCard)) % Load current card button
uicontrol(uicontrol("Style","pushbutton","Position", [screenPos(3)*0.75, screenPos(4)*0.55, 60, 92],"CData",imread("cardIcons\Back.jpg"),"Callback",@confirm))
% Load pick up card button

function confirm(~,~)
% This function controls what the card button does

confirmOutcome = questdlg("Are you sure you want to choose this card","Confirm","Yes","No","Yes");
% Confirm with the player

if confirmOutcome == "Yes"
    % If the player says yes,
    % Close everything, ready for the next turn
    close all
    currentPlayer = currentPlayer+1; % Change to next player
    uiwait(msgbox("Are you ready for your turn, Player " + num2str(currentPlayer) + "?","Player " + num2str(currentPlayer)));
    nextTurn(cards,numPlayers,playerHands,currentCard,currentCardStr,sizePlayerHands,currentPlayer)
    % Load next player
end

end
end