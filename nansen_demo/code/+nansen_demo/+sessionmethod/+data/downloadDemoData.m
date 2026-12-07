function varargout = downloadDemoData(sessionObject, varargin)
%DOWNLOADDEMODATA Download demo data for selected session
%   Downloads a small (500MB) two-photon sample file for the selected
%   session


% % % % % % % % % % % % CONFIGURATION CODE BLOCK % % % % % % % % % % % % 
    
    % Get struct of parameters from local function
    params = getDefaultParameters();
    
    % Create a cell array with attribute keywords
    ATTRIBUTES = {'serial', 'queueable'};   

    
% % % % % % % % % % % % % DEFAULT CODE BLOCK % % % % % % % % % % % % % % 
    
    % Create a struct with "attributes" using a predefined pattern
    import nansen.session.SessionMethod
    fcnAttributes = SessionMethod.setAttributes(params, ATTRIBUTES{:});
    
    if ~nargin && nargout > 0
        varargout = {fcnAttributes};   return
    end
    
    % Parse name-value pairs from function input and update parameters
    params = utility.parsenvpairs(params, [], varargin);
    
    
% % % % % % % % % % % % % % CUSTOM CODE BLOCK % % % % % % % % % % % % % % 
    
    % Get the session folder
    rawDataLocation = sessionObject.DataLocation(1);
    sessionFolder = fullfile(rawDataLocation.RootPath, rawDataLocation.Subfolders);
    
    % Create session folder if it does not exist
    if ~isfolder(sessionFolder)
        sessionObject.createSessionFolder('Rawdata', 'force', true)
    end

    appInstance = nansen.App.getInstance();

    % The files are assets of a release in the nansen-demo-data repository
    releaseURL = "https://github.com/NansenProjects/nansen-demo-data/releases/download/v1.0.0";
    recordingName = "20220503_17_05_26_m1442-20220503-01_XYT_1000";

    rawDownloadURI = matlab.net.URI(releaseURL + "/" + recordingName + ".raw");
    rawSavePath = fullfile(sessionFolder, rawDownloadURI.Path(end));
    downloadFile(rawSavePath, rawDownloadURI, "DisplayMode", params.DialogMode, "Figure", appInstance.Figure)

    iniDownloadURI = matlab.net.URI(releaseURL + "/" + recordingName + ".ini");
    iniSavePath = fullfile(sessionFolder, iniDownloadURI.Path(end));
    downloadFile(iniSavePath, iniDownloadURI)

    filePath = sessionObject.getDataFilePath('TwoPhotonSeries_Original');
    assert(strcmp(filePath, rawSavePath), ...
        'File must be reckognized as TwoPhotonSeries_Original')
    
    % Return session object (please do not remove):
    % if nargout; varargout = {sessionObject}; end
end


function params = getDefaultParameters()
%getDefaultParameters Get the default parameters for this session method
%
%   params = getDefaultParameters() should return a struct, params, which 
%   contains fields and values for parameters of this session method.

    % Add fields to this struct in order to define parameters for this
    % session method:
    params = struct();
    params.DialogMode = 'Dialog Box';
end