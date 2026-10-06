close all;
clear;
clc();

fopen("acq.txt","r");

kepdb = 60; 


% <AcquisitionSettingsTableName UseOffAxisPosition="true" Active="true" ParkDetector="false" Type="LEGO_01" CameraName="II" CurrentReference="0" PlateOffset="OpenPlateOffset" DarkImage="LEGO_01Dark" LightImage="LEGO_01Light" MinImage="LEGO_01Min" MaxImage="LEGO_01Max" LightReference="8000" DarkReference="4000" MinReference="446" MinImageMeanGV="446" MaxReference="10220" MaxImageMeanGV="10255" LightPlateOffset="LightPlateOffset" DarkPlateOffset="DarkPlateOffset" GammaCorrectionMethod="2" Voltage="100" Current="200" Spot="0" LockZAxis="true" ZAxis="-1.997" UAxis="0" VAxis="0" WAxis="0" AAxis="89.819997258911215" BAxis="-1.2067502946167712" CAxis="0" PixelPerMM="1" Angle="0" Elevation="0" LockAngle="false" Average="25" Integration="1" Exposure="151" Gain="0" AdcLow="0" AdcHigh="0" EntryWindowSize="76.199999999999989" ObjectDetectorDistance="165" DetectorPixelSize="0.05" ScanSpeed="100" Zoom="false" FStop="15" SFTAlgorithmName="SFT" SFTAlgorithmVersion="9.0.0.1">
%     <TableOffset xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
%       <X>0</X>
%       <Y>0</Y>
%     </TableOffset>
%     <Pixel xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">
%       <Width>1536</Width>
%       <Height>864</Height>
%     </Pixel>
%   </AcquisitionSettingsTableName>

for i= 1:kepdb
    fprintf('<AcquisitionSettingsTableName UseOffAxisPosition="true" Active="true" ParkDetector="false" Type="LEGO_01_%d" CameraName="II" CurrentReference="0" PlateOffset="OpenPlateOffset" DarkImage="LEGO_01Dark_%d" LightImage="LEGO_01Light_%d" MinImage="LEGO_01Min_%d" MaxImage="LEGO_01Max_%d" LightReference="8000" DarkReference="4000" MinReference="446" MinImageMeanGV="446" MaxReference="10220" MaxImageMeanGV="10255" LightPlateOffset="LightPlateOffset" DarkPlateOffset="DarkPlateOffset" GammaCorrectionMethod="2" Voltage="100" Current="200" Spot="0" LockZAxis="true" ZAxis="-1.6" UAxis="0" VAxis="0" WAxis="0" AAxis="%d" BAxis="-1.2067502946167712" CAxis="0" PixelPerMM="1" Angle="0" Elevation="0" LockAngle="false" Average="25" Integration="1" Exposure="151" Gain="0" AdcLow="0" AdcHigh="0" EntryWindowSize="76.199999999999989" ObjectDetectorDistance="165" DetectorPixelSize="0.05" ScanSpeed="100" Zoom="false" FStop="15" SFTAlgorithmName="SFT" SFTAlgorithmVersion="9.0.0.1"> \n', i , i ,i ,i,i,300/kepdb*i-150)
    fprintf('   <TableOffset xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">\n');
    fprintf('       <X>0</X>\n');
    fprintf('       <Y>0</Y>\n');
    fprintf('   </TableOffset>\n');
    fprintf('   <Pixel xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance">\n');
    fprintf('       <Width>1536</Width>\n');
    fprintf('       <Height>864</Height>\n');
    fprintf('       <Height>864</Height>\n');
    fprintf('   </Pixel>\n');
    fprintf('</AcquisitionSettingsTableName>\n');
end
