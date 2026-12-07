
clc;
clear;

start = 'CBA';
goal = 'ABC';

open = {start};              % Open List
parent = containers.Map;     % Store previous state
action = containers.Map;     % Store operation performed

parent(start) = '';           % Initial state has no parent

step = 1;

while ~isempty(open)

    % Calculate heuristic for every state
    h = cellfun(@(x) sum(x ~= goal), open);

    [~, idx] = min(h);

    s = open{idx};                  %Select the best state
    open(idx) = [];                 %Remove selected from open List

    % Display current state and heuristic
    fprintf("Step %d: Current State = %s, Heuristic = %d\n", ...
        step, s, sum(s ~= goal));

    step = step + 1;                %Increase step counter

    if strcmp(s, goal)              %check whether
        disp("Goal State Reached");
        break;
    end

    for i = 1:length(s)-1

        ns = s;

        % Swap adjacent letters
        ns([i i+1]) = ns([i+1 i]);

        if ~isKey(parent, ns)                   %check whether the state already exits

            parent(ns) = s;                     %store the previous state

            action(ns) = sprintf("Swap %c and %c", ...
                s(i), s(i+1)); %store the action

            open{end+1} = ns;

        end
    end
end
