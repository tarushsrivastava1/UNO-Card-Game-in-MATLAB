function [sizeCards,sizePlayerHands,playerHands,cards] = pickUp(sizeCards,sizePlayerHands,playerHands,cards)
% This function picks up a card and places it in the hand.

% Load the size of the cards array, player hands array, and the two arrays.
% These will also need to be outputted with their updated values.

newC = 0; % Temporary value for new card
while newC == 0 % While this value is zero
    m = randi(sizeCards(1)); % Generate random value for the rows of cards
    n = randi(sizeCards(2)); % Generate random value for the columns of cards. This generates coordinates.
    newC = cards(m,n); % Set that temporary value to this coordinate. 
    % If the coordinate is empty and contains a zero, it will run again. If
    % not then it will stop running
end
if playerHands(1,sizePlayerHands(2)) == 0 % If there is a spot in the hand that is empty
    playerHands(1,sizePlayerHands(2)) = newC; % It will place that card in this spot.

else % If not empty
    playerHands = [playerHands zeros(sizePlayerHands(1),1)]; 
    % Add a column of zeros to every hand. Need to keep the dimension of
    % the array consistent. The hand will still be empty, but cannot have
    % one hand with 8 elements while the others have 7. 

    sizePlayerHands = size(playerHands); % Update the size of playerHands
    playerHands(1,sizePlayerHands) = newC; % Set the last value (which is zero because it was checked before) to this card
end

end