    clear;
    clc;
    
    x_pos = [0] - 103.903; %slices
    y_pos = 155.19775390625;
    z_pos = -1.6;

    b_pos = -1.2067502737045288;
    
    number_of_views_per_slice= 300;
    
    total_number_of_views = length(x_pos)*number_of_views_per_slice;
    
    program_name = "\test_004";
    
    Out_folder = "C:\Users\Bulcsu's framework\Desktop\oskola\S11\bagi_bulcsu_dipterv\nordson_files\outputs";
    
    
    %% Create static files 
    
    if ~isfolder(Out_folder)
        mkdir(Out_folder);
    end
    
    if isfolder(Out_folder+program_name)
        error("output already exists uder this name")
    else
        mkdir(Out_folder+program_name)
    end
    
    % \[Content_types].xml
    copyfile("static_files\[Content_Types].xml",Out_folder+program_name)
    
    % \_rels\.rels
    mkdir(Out_folder+program_name+"\_rels")
    copyfile("static_files\.rels",Out_folder+program_name+"\_rels")
    
    % \libaryTransport
    mkdir(Out_folder+program_name+"\libary_Transport\_rels")
    copyfile("static_files\head.xml.rels",Out_folder+program_name+"\libary_Transport\_rels")
    copyfile("static_files\head.xml",Out_folder+program_name+"\libary_Transport")
    
    %\libaryTransport\programd310ea80-1f91-4955-9044-d921210e1c4f
    mkdir(Out_folder+program_name+"\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f")
    copyfile("static_files\changeLog.xml",Out_folder+program_name+"\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f")
    
    
    %% Create acuseq XML

    %creating file
    acusec = fopen(Out_folder+program_name+"\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f\acqseq20250812_112832.xml","w");
    
    %intro
    fprintf(acusec, '<?xml version="1.0"?>\n');
    fprintf(acusec, '<AcqSequence xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" CompilerVersion="1.2" CompilerType="Automatic" InspectionProgramId="d310ea80-1f91-4955-9044-d921210e1c4f" InspectionProgramVersion="3" CreatedBySystem="XT3Plus-4325" CreationTime="2025-08-12T11:48:32.3659028+02:00">\n');
    fprintf(acusec, '\t<Stages>\n');
    fprintf(acusec, '\t\t<AcqSequenceStage Locked="false">\n');
    fprintf(acusec, '\t\t\t<Steps>\n');

    %Acqsteps

    acqstep_num = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice

            hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
            item_id(acqstep_num,:) = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];

            acq_implementation(acqstep_num) = "HIGH_res_view_"+ int2str(acqstep_num);  %<---------------------------------------------------to fill in 

            fprintf(acusec, '\t\t\t\t<AcqStep AcquisitionOrder="%d" Id="%d" AcqImplementationId="%s" Mandatory="false">\n',acqstep_num, acqstep_num, acq_implementation(acqstep_num));
            fprintf(acusec, '\t\t\t\t\t<AxisTupel xsi:type="XYZABCPosition" X="%d" Y="%d" Z="%d" A="%d" B="%d" C="0" />\n', x_pos(slices),y_pos,z_pos,300/number_of_views_per_slice*view_index-150,b_pos);
            fprintf(acusec, '\t\t\t\t\t<Items>\n');
            fprintf(acusec, '\t\t\t\t\t\t<ItemRelation ItemId="%s" />\n', item_id(acqstep_num, :));
            fprintf(acusec, '\t\t\t\t\t</Items>\n');
            fprintf(acusec, '\t\t\t\t</AcqStep>\n');

            acqstep_num = acqstep_num +1;
        end
    end

    %verse
    fprintf(acusec, '\t\t\t</Steps>\n');
    fprintf(acusec, '\t\t\t<DependsOnItemIds />\n');
    fprintf(acusec, '\t\t</AcqSequenceStage>\n');
    fprintf(acusec, '\t</Stages>\n');
    
    %acqimplementations

    fprintf(acusec, '\t<AcqImplementations>\n');

    implementation_num = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice
            fprintf(acusec, '\t\t<AcqImplementation Id="%s" Name="%s">\n', ...
                acq_implementation(implementation_num), acq_implementation(implementation_num));
            fprintf(acusec, '\t\t\t<MachineGeometry xsi:type="PerspectiveGeometry">\n');
            fprintf(acusec, '\t\t\t\t<Description>\n');
            fprintf(acusec, '\t\t\t\t\t<EntryWindowSize>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Width>135.46666666666664</Width>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Height>76.199999999999989</Height>\n');
            fprintf(acusec, '\t\t\t\t\t</EntryWindowSize>\n');
            fprintf(acusec, '\t\t\t\t\t<MMPerPixel>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Width>1</Width>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Height>1</Height>\n');
            fprintf(acusec, '\t\t\t\t\t</MMPerPixel>\n');
            fprintf(acusec, '\t\t\t\t\t<DetectorPixels>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Width>1536</Width>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Height>864</Height>\n');
            fprintf(acusec, '\t\t\t\t\t</DetectorPixels>\n');
            fprintf(acusec, '\t\t\t\t\t<BorderSize>50</BorderSize>\n');
            fprintf(acusec, '\t\t\t\t\t<ObjectDetectorDistance>165</ObjectDetectorDistance>\n');
            fprintf(acusec, '\t\t\t\t\t<ZAxis>-1.6000</ZAxis>\n');
            fprintf(acusec, '\t\t\t\t\t<DetectorAxis>\n');
            fprintf(acusec, '\t\t\t\t\t\t<X>0</X>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Y>0</Y>\n');
            fprintf(acusec, '\t\t\t\t\t</DetectorAxis>\n');
            fprintf(acusec, '\t\t\t\t\t<TableOffset>\n');
            fprintf(acusec, '\t\t\t\t\t\t<X>0</X>\n');
            fprintf(acusec, '\t\t\t\t\t\t<Y>0</Y>\n');
            fprintf(acusec, '\t\t\t\t\t</TableOffset>\n');
            fprintf(acusec, '\t\t\t\t</Description>\n');
            fprintf(acusec, '\t\t\t</MachineGeometry>\n');
            fprintf(acusec, '\t\t</AcqImplementation>\n');
            implementation_num = implementation_num + 1;
        end 
    end

    fprintf(acusec, '\t</AcqImplementations>\n');
    fprintf(acusec, '\t<AcqStepGroups />\n');
    fprintf(acusec, '</AcqSequence>\n');

    %% Create program XML
    
    program_xml = fopen(Out_folder+program_name+"\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f\program.xml","w");
    
    %intro
    fprintf(program_xml, '<?xml version="1.0"?>\n');
    fprintf(program_xml, '<InspectionProgram xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" Name="%s" Version="3" FormatVersion="5.0" Id="d310ea80-1f91-4955-9044-d921210e1c4f" ItemTreeRootId="134e0388-7016-4fc5-9f85-9b1a780400fe">\n',extractAfter(program_name,1));
    fprintf(program_xml, '\t<ItemTreeRoot Name="_%s" Id="134e0388-7016-4fc5-9f85-9b1a780400fe" ItemType="Board" Bounds="-871.902999999999,-276.802246093749,0,1536.00000012207,864.000244093749,1.6">\n',  extractAfter(program_name,1));
    fprintf(program_xml, '\t\t<Childs>\n');
    fprintf(program_xml, '\t\t\t<InspectionItemGroup Name="1" Id="483677f5-b8f8-4f85-a79f-61e952acc3f5" ItemType="Module" Bounds="-871.402999999998,-276.302246093748,0,1535.00000012206,863.000244093746,1.6">\n');
    fprintf(program_xml, '\t\t\t\t<Childs>\n');
    fprintf(program_xml, '\t\t\t\t\t<InspectionItemGroup Name="Dummy" Id="b9566eab-db03-4ecf-8391-0005846988da" ItemType="Device" Bounds="-767.499999999998,-431.500122093748,0,1535.00000012206,863.000244093746,0" Transform="1,0,0,0,0,1,0,0,0,0,1,0,-103.903,155.197876,0,1">\n');
    fprintf(program_xml, '\t\t\t\t\t\t<Childs>\n');

    %inspection_items
    hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
    layer_id = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];

    hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
    gu_id_2 = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];

    hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
    gu_id_3 = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];
   
    inspection_index = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice

            hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
            inspection_id(inspection_index,:) = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];

            hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
            gu_id(inspection_index,:) = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];

            fprintf(program_xml, '\t\t\t\t\t\t\t<InspectionItem Name="Dummy" Id="%s" ItemType="Item" Bounds="-767.999999999997,-430.999999999998,0,1534.99999999999,862.999999999996,0" Transform="1,0,0,0,0,1,0,0,0,0,1,0,0.499999999999005,-0.499877999999995,0,1" LayerId="%s">\n', inspection_id(inspection_index,:), layer_id);
            fprintf(program_xml, '\t\t\t\t\t\t\t<CommandIds>\n');
            fprintf(program_xml, '\t\t\t\t\t\t\t\t<guid>%s</guid>\n', gu_id(inspection_index,:));
            fprintf(program_xml, '\t\t\t\t\t\t\t\t<guid>%s</guid>\n', gu_id_2);
            fprintf(program_xml, '\t\t\t\t\t\t\t\t<guid>%s</guid>\n', gu_id_3);
            fprintf(program_xml, '\t\t\t\t\t\t\t</CommandIds>\n');
            fprintf(program_xml, '\t\t\t\t\t\t\t</InspectionItem>\n');
            inspection_index = inspection_index+1;
        end 
    end

    fprintf(program_xml, '\t\t\t\t\t\t</Childs>\n');
    fprintf(program_xml, '\t\t\t\t\t</InspectionItemGroup>\n');
    fprintf(program_xml, '\t\t\t\t</Childs>\n');
    fprintf(program_xml, '\t\t\t</InspectionItemGroup>\n');
    fprintf(program_xml, '\t\t</Childs>\n');
    fprintf(program_xml, '\t</ItemTreeRoot>\n');

    %Inspection Commands

    fprintf(program_xml, '\t<InspectionCommands>\n');

    acq_command_index =1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice

            hex = dec2hex(randi([0 15],1,32))'; hex = lower(hex(:))';
            AcqTypeSpecId(acq_command_index, :) = [hex(1:8) '-' hex(9:12) '-' hex(13:16) '-' hex(17:20) '-' hex(21:32)];

            

            fprintf(program_xml, '\t\t<AcqCommand Name="Dummy" Id="%s" VoiSize="1,1,0" AcqTypeSpecId="%s">\n', gu_id(acq_command_index,:),AcqTypeSpecId(acq_command_index,:));
            fprintf(program_xml, '\t\t\t<CommandType>Acq</CommandType>\n');
            fprintf(program_xml, '\t\t</AcqCommand>\n');

            acq_command_index = acq_command_index+1;

        end
    end

    fprintf(program_xml, '\t</InspectionCommands>\n');

    %AcqTypeSpecs

    fprintf(program_xml, '\t<AcqTypeSpecs>\n');

    AcqTypeSpecs_index = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice
            
            fprintf(program_xml, '\t\t<AcqTypeSpec Name="%s" Id="%s" ViewKind="Xray" />\n', acq_implementation(AcqTypeSpecs_index),AcqTypeSpecId(AcqTypeSpecs_index,:));
          
            AcqTypeSpecs_index = AcqTypeSpecs_index+1;

        end
    end

    fprintf(program_xml, '\t</AcqTypeSpecs>\n');

    %Layers

    fprintf(program_xml, '\t<Layers>\n');
    fprintf(program_xml, '\t\t<Layer Name="Bottom" Id="%s" />\n', layer_id);
    fprintf(program_xml, '\t</Layers>\n');

    %HeadProperties

    fprintf(program_xml, '\t<HeadProperties>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="ImageBorder">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:string">50</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="SequenceOptimizationMethod">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:int">0</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="ViewOptimizationMethod">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:int">0</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="OptimizationLevel">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:int">0</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="Prioritization">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:int">0</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="IsolateModules">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:boolean">true</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="GroupStacks">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:boolean">true</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="GroupVolumes">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:boolean">true</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t\t<InspectionProgramProperty Key="ExpectedCycleTime">\n');
    fprintf(program_xml, '\t\t\t<Value xsi:type="xsd:string">10.65</Value>\n');
    fprintf(program_xml, '\t\t</InspectionProgramProperty>\n');
    fprintf(program_xml, '\t</HeadProperties>\n');
    fprintf(program_xml, '\t<InspectionVariants />\n');
    fprintf(program_xml, '</InspectionProgram>\n');

    %% change logs

    change_xml = fopen(Out_folder + program_name + "\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f\changeLog.xml", "w");

    fprintf(change_xml, '<?xml version="1.0"?>\n');
    fprintf(change_xml, '<ChangeLog xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" InspectionProgramId="d310ea80-1f91-4955-9044-d921210e1c4f" InspectionProgramVersion="3">\n');
    fprintf(change_xml, '\t<ChangeRecords>\n');
    fprintf(change_xml, '\t\t<TeachAndGoRecord Name="2025-08-12 11:14:58.439" ChangeRecordType="TeachAndGoCommand" AffectedId="d310ea80-1f91-4955-9044-d921210e1c4f" TimeStamp="2025-08-12T11:14:58.4391515+02:00" />\n');
    fprintf(change_xml, '\t\t<SaveInspectionProjectRecord Name="%s" ChangeRecordType="SaveCommand" AffectedId="d310ea80-1f91-4955-9044-d921210e1c4f" TimeStamp="2025-08-12T11:24:37.2869617+02:00" Version="1" />\n', extractAfter(program_name,1));
    fprintf(change_xml, '\t\t<SaveInspectionProjectRecord Name="%s" ChangeRecordType="SaveCommand" AffectedId="d310ea80-1f91-4955-9044-d921210e1c4f" TimeStamp="2025-08-12T11:27:41.2089594+02:00" Version="1" />\n',  extractAfter(program_name,1));
    fprintf(change_xml, '\t\t<TeachAndGoRecord Name="2025-08-12 11:27:45.235" ChangeRecordType="TeachAndGoCommand" AffectedId="00000000-0000-0000-0000-000000000000" TimeStamp="2025-08-12T11:27:45.2358988+02:00" />\n');
    fprintf(change_xml, '\t\t<SaveInspectionProjectRecord Name="%s" ChangeRecordType="SaveCommand" AffectedId="d310ea80-1f91-4955-9044-d921210e1c4f" TimeStamp="2025-08-12T11:33:00.7275649+02:00" Version="2" />\n', extractAfter(program_name,1));
    fprintf(change_xml, '\t\t<SaveInspectionProjectRecord Name="%s" ChangeRecordType="SaveCommand" AffectedId="d310ea80-1f91-4955-9044-d921210e1c4f" TimeStamp="2025-08-12T11:34:40.0523614+02:00" Version="2" />\n',  extractAfter(program_name,1));
    fprintf(change_xml, '\t\t<TeachAndGoRecord Name="2025-08-12 11:34:41.844" ChangeRecordType="TeachAndGoCommand" AffectedId="00000000-0000-0000-0000-000000000000" TimeStamp="2025-08-12T11:34:41.8444318+02:00" />\n');
    fprintf(change_xml, '\t\t<SaveInspectionProjectRecord Name="%s" ChangeRecordType="SaveCommand" AffectedId="d310ea80-1f91-4955-9044-d921210e1c4f" TimeStamp="2025-08-12T11:48:32.3858119+02:00" Version="3" />\n', extractAfter(program_name,1));
    fprintf(change_xml, '\t</ChangeRecords>\n');
    fprintf(change_xml, '</ChangeLog>\n');

    fclose(change_xml);