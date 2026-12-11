cards = []; % Start with an empty array. This will encase all the cards.

for rowCards = 1:8 % Create 8 rows of cards, 2 per colour since two copies of each card
    cards = [cards;0:13]; 
        
    for colCards = 1:14 % For each column
        
        if rowCards < 5 && colCards < 14 % For top half of array
            cards(rowCards,colCards) = cards(rowCards,colCards) + (rowCards * 100); % Add 100 x row number, each row representing a different colour.
        
        elseif rowCards > 4 && colCards < 14
            cards(rowCards,colCards) = cards(rowCards,colCards) + ((rowCards-4) * 100); % Done again to double the cards
        
        elseif rowCards < 5
            cards(rowCards,colCards) = 500; % Wild card, unique case, done manually
        
        elseif rowCards > 4    
            cards(rowCards,colCards) = 600; % Wild card again
            cards(rowCards,1) = 0; % Four spaces left over, assigning them to 0 because wont be used.
        end
    end
end
disp(cards)

% Code is working like expected
%   100   101   102   103   104   105   106   107   108   109   110   111   112   555
%   200   201   202   203   204   205   206   207   208   209   210   211   212   555
%   300   301   302   303   304   305   306   307   308   309   310   311   312   555
%   400   401   402   403   404   405   406   407   408   409   410   411   412   555
%     0   101   102   103   104   105   106   107   108   109   110   111   112   666
%     0   201   202   203   204   205   206   207   208   209   210   211   212   666
%     0   301   302   303   304   305   306   307   308   309   310   311   312   666
%     0   401   402   403   404   405   406   407   408   409   410   411   412   666

% The above outcome is desired