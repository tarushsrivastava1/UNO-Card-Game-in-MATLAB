x = 0;
while x < 2 || x > 7 
    prompt = "Welcome to UNO! How many players are playing? (Max 7)"; % Message in input dialogue box.
    dlgTitle = "UNO!"; % Title of input dialogue box.

    selectPlayers = (inputdlg(prompt,dlgTitle)); % A dialogue box is produced to receive user input.
    x = str2num(selectPlayers{1});  % Output is a string so must be converted to a number.

    if x < 2
        uiwait(msgbox("Who are you going to play with? Yourself? Start again.")) % Make sure user picks value more than 2
        continue
    elseif x > 7
        uiwait(msgbox("Please pick a number less than 8.")) % Make sure user picks value less than 8.
        continue
    else
        break % Otherwise, continue
    end
end

% Code is working like expected 
