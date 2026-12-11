A = [1:5;6:10;11:15]; % Random matrix
sizeA = size(A); % Size of matrix
for m = 1:10 % Run test 10 times
disp(A) % Show matrix on each test
tempHold = A(sizeA(1),:); % Temporarily hold the last row
for q = sizeA(1):-1:2 % Go through every row except the first, biggest to smallest
    A(q,:) = A(q-1,:); % Move every row up one
end
A(1,:) = tempHold; % Add back last row to the beginning
disp("Turn " + num2str(m)) % Display which turn it was
disp(A)
end


% After testing, this code is working how I want it to.