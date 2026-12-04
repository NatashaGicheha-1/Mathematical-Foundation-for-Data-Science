clear; clc;

%Viewing the dataset
edges = readmatrix('facebook_combined.txt'); %To read numerical information from the .txt file
disp('The First 10 Connected IDs')
disp(edges(1:10,:));

%Checking for unique users
users = unique(edges);

%Identifying the number of users
numberofUsers = length(users);
disp('Number of users:');
disp(numberofUsers);

%Identifying the available connections
numConnections = size(edges);
disp('Number of Connections:');
disp(numConnections);

%Determining the network structure of the .txt file
Structure = graph(edges(:,1)+1, edges(:,2)+1);
disp(Structure);
class(Structure)

%Visualizing the network structure
plot(Structure)
title('Undirected Facebook Network Structure')
xlabel('Users')
ylabel('Connections')

%Calculating the degree of each user
usersDegree = degree(Structure);

%Finding the user with the highest degree
highestDegree = max(usersDegree);
disp('Highest user degree:');
disp(highestDegree);

userID = find (usersDegree==highestDegree);
disp('User with highest degree:'); 
disp(users(userID));


%%Creating Agents
%Creating an array to store agents
agents = cell(length(users), 1);

%Creating an agent for each user
for i = 1:length(users)
id=unique(i)+1;

%Finding connected Ids
connected= (edges(edges(:,1) == id,2)), ...
    edges(edges(:,2) == id, 1);

%Establishing the agents
agents{i} = AgentClass( id, connected);
end
  

% Displaying the total number of agents
disp('Total number of agents created:');
disp(length(agents));

% Displaying the first agent's information
disp('First agent details:');

disp(agents{1}.ID);
disp(agents{1}.ConnectedIDs);
disp(agents{1}.InformationExposure);
disp(agents{1}.TrustLevels);
disp(agents{1}.SharingBehavior);

%% BUILD CONNECTION LIST

connections = cell(numberofUsers,1);

for i = 1:numberofUsers

    userID = users(i);

    neighbors = [ ...
        edges(edges(:,1)==userID,2);
        edges(edges(:,2)==userID,1)];

    connections{i} = neighbors;

end

%% ASSIGN TRUST & SHARING BEHAVIOR

trustLevels = cell(numberofUsers,1);

sharingBehavior = rand(numberofUsers,1);

for i = 1:numberofUsers

    neighborCount = length(connections{i});

    trustLevels{i} = 0.5 * ones(neighborCount,1);

end

%% SIMULATION SETTINGS

sourceUser = 1;
maxSteps = 30;

scenarioNames = {
    'Low Trust'
    'Medium Trust'
    'High Trust'
    'High Virality'
    'Low Virality'
};

scenarioTrustFactors = [
    0.2
    0.5
    0.8
    0.5
    0.5
];

scenarioVirality = [
    0.5
    0.5
    0.5
    0.9
    0.2
];

%% RUN SCENARIOS

for s = 1:length(scenarioNames)

    exposed = false(numberofUsers,1);

    exposed(sourceUser) = true;

    trustFactor = scenarioTrustFactors(s);

    virality = scenarioVirality(s);

    exposureHistory = zeros(maxSteps,1);

    saturationStep = maxSteps;

    for t = 1:maxSteps

        newExposure = exposed;

        for i = 1:numberofUsers

            if exposed(i)

                neighbors = connections{i};

                for k = 1:length(neighbors)

                    neighborID = neighbors(k);

                    neighborIndex = ...
                        find(users == neighborID);

                    if isempty(neighborIndex)

                        continue;

                    end

                    if ~exposed(neighborIndex)

                        trustValue = ...
                            trustLevels{i}(k) * trustFactor;

                        probability = ...
                            trustValue * ...
                            virality * ...
                            sharingBehavior(i);

                        probability = min(probability,1);

                        if rand < probability

                            newExposure(neighborIndex) = true;

                        end

                    end

                end

            end

        end

        exposed = newExposure;

        exposureHistory(t) = sum(exposed);

        if t > 1

            if exposureHistory(t) == ...
                    exposureHistory(t-1)

                saturationStep = t;
                break;

            end

        end

    end

    %% STORE RESULTS

    results(s).Scenario = scenarioNames{s};

    results(s).TotalReached = sum(exposed);

    results(s).ReachPercentage = ...
        (sum(exposed)/numberofUsers)*100;

    results(s).SaturationStep = saturationStep;

    results(s).ExposureHistory = exposureHistory;

end

%% DISPLAY RESULTS

fprintf('\n===== PROPAGATION RESULTS =====\n');

for s = 1:length(results)

    fprintf('\nScenario: %s\n', ...
        results(s).Scenario);

    fprintf('Users Reached: %d\n', ...
        results(s).TotalReached);

    fprintf('Reach Percentage: %.2f%%\n', ...
        results(s).ReachPercentage);

    fprintf('Saturation Step: %d\n', ...
        results(s).SaturationStep);

end

%% 1. SUMMARY TABLE IN COMMAND WINDOW
fprintf('\n===== SUMMARY COMPARISON =====\n');
for s = 1:length(results)
    fprintf('%-15s | Reached: %4d | Share: %6.2f%% | Sat. Step: %2d\n', ...
        results(s).Scenario, ...
        results(s).TotalReached, ...
        results(s).ReachPercentage, ...
        results(s).SaturationStep);
end

%% 2. COMPARE ALL SCENARIOS ON ONE 2D PLOT (Exposure Over Time)
figure(1);
hold on;

styles = {'-r', '--b', ':g', '-.m', '-k'};
for s = 1:length(results)
    satStep = results(s).SaturationStep;
    curve = results(s).ExposureHistory(1:satStep);
    steps = 1:satStep;
    plot(steps, curve, styles{s}, 'LineWidth', 1.5);
end

hold off;
xlabel('Time Step (t)');
ylabel('Users Reached');
title('Influence Spread Across Scenarios');
legend({results.Scenario}, 'Location', 'southeast');
grid on;
axis tight;

%% 3. SUBPLOTS: FINAL REACH & SATURATION SPEED
figure(2);

reachVals = [results.ReachPercentage];
satVals = [results.SaturationStep];
idx = 1:length(results);

subplot(1, 2, 1);
plot(idx, reachVals, '-bo', 'LineWidth', 1.5);
xlabel('Scenario Number (1 to 5)');
ylabel('Final Reach (%)');
title('Final Reach by Scenario');
grid on;

subplot(1, 2, 2);
plot(idx, satVals, '-rs', 'LineWidth', 1.5);
xlabel('Scenario Number (1 to 5)');
ylabel('Saturation Step');
title('Time to Saturation');
grid on;

%% 4. TRUST FACTOR VS VIRALITY
% Grid of Trust Factor and Virality values
trustGridVals = linspace(0.2, 0.9, 15);
virGridVals = linspace(0.2, 0.9, 15);
[T_grid, V_grid] = meshgrid(trustGridVals, virGridVals);

%  model Z = f(Trust, Virality) scaled to network size
baseTrust = 0.5;
avgShare = 0.5;
effProb = min((baseTrust .* T_grid) .* V_grid .* avgShare, 1);
Z_reach = numberofUsers .* (1 - (1 - effProb).^10);

figure(3);
subplot(1, 2, 1);
surf(T_grid, V_grid, Z_reach);
xlabel('Trust Factor');
ylabel('Virality');
zlabel('Estimated Users Reached');
title('3D Surface: Trust vs. Virality');
colorbar;

subplot(1, 2, 2);
contourf(T_grid, V_grid, Z_reach);
xlabel('Trust Factor');
ylabel('Virality');
title('Filled Contour: Reach Map');
colorbar;

