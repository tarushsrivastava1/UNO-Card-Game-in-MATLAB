A = [1:5;6:10;11:15]; % Random matrix
sizeA = size(A); % Size of matrix
for m = 1:10 % Run test 10 times
disp(A) % Show matrix on each test
tempHold = A(1,:); % Temporarily hold the first row
for q = 1:sizeA(1)-1 % Go through every row except the last, smallest to biggest
    A(q,:) = A(q+1,:); % Move every row down one.
end
A(sizeA(1),:) = tempHold; % Add back first row to the end
disp("Turn " + num2str(m)) % Display which turn it was
disp(A)
end


% After testing, this code is working how I want it to.