
clc; clear;

% Graph (Adjacency List)
graph.A = {'B','C'};        %A is connected to B and C
graph.B = {'D'};
graph.C = {'E'};
graph.D = {'G'};
graph.E = {'G'};
graph.G = {};               %G has no neighbour

% Heuristic values
h.A = 6; h.B = 4; h.C = 5;
h.D = 2; h.E = 3; h.G = 0;

start = 'A';
goal = 'G';

open = {start};
parent = containers.Map;
parent(start) = '';

disp("Best First Search Traversal:");

while ~isempty(open)

    % Select node with minimum h
    hvals = cellfun(@(x) h.(x), open);
    [~,idx] = min(hvals);

    current = open{idx};
    open(idx) = [];

    disp(["Expanding Node: " current]);

    if strcmp(current,goal)
        break;
    end

    % Expand neighbours
    for i = 1:length(graph.(current))

        child = graph.(current){i};

        if ~isKey(parent,child)
            parent(child) = current;
            open{end+1} = child;
        end
    end
end

disp("Final path from start to goal:");

path = {};

s = goal;                   % Create an emty cell array for storing the path

while ~isempty(s)            %continue until the start node is reached 
    path{end+1} = s;        %Store the current node in the path 
    s = parent(s);          %move to the parent node 
end

path = fliplr(path);        %Reverse 

disp(path);
