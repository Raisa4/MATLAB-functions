function [path] = heuristic_greedy(start_position, probabilities, Adj)
    %nr de stari pe care le avem
    ns = length(probabilities);

    %path incepe la start_position
    path = [start_position];
    %visited retine celulele vizitate
    visited = zeros(ns, 1);
    visited(start_position) = 1;

    while ~isempty(path)
        current_position = path(end);
        %daca ajungem in win ne oprim
        if current_position == ns - 1
            return;
        end
        % guess va retine probabilitaea cea mai buna
        guess = -inf;
        %guess_position va retine nr celulii cu prob cea mai buna
        guess_position = 0;
        %neighbors e linia din Adj specifica celulei la care sunt pt simplitate
        neighbors = Adj(current_position, :);
        %verificam fiecare stare
        for i = 1:ns
            %daca nodul este vecin si nu e vizitat si probabilitatea
            %e maxima il retinem
            if neighbors(i) ~= 0 && visited(i) == 0 && probabilities(i) > guess
                guess = probabilities(i);
                guess_position = i;
            end
        end
        %guess a ramas 0 si deci nu am gasit un vecin valid
        if guess_position == 0
            path(end) = [];
        else
            %daca am gasit un guess atunci ne mutam pe el
            visited(guess_position) = 1;
            path(end + 1) = guess_position;
        end
    end
end


