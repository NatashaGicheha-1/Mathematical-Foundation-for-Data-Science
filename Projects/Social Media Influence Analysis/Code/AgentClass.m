%%Creating an Agent Class representing users within the social network
classdef AgentClass < handle

% Defining the class properties
properties 
    ID
    InformationExposure
    TrustLevels
    SharingBehavior
    ConnectedIDs
end


%Initializing the agent class
methods
    function obj = AgentClass(id, connected)
        obj.ID = id;
        obj.ConnectedIDs = connected;

%Checking whether users have seen the information
obj.InformationExposure = false;

%Keeping track of user's connections
obj.ConnectedIDs = connected;

%Assigning trust levels among agents
obj.TrustLevels = 0.5*ones(1,length(connected))

%Creating random propensities for sharing behavior
obj.SharingBehavior = rand();

    end
end
end


     
       