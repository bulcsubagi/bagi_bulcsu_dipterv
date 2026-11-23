    clear;
    clc;
    
    x_pos = [0] - 103.903; %slices
    y_pos = 155.19775390625;
    z_pos = -1.6;

    b_pos = -1.2067502737045288;
    
    number_of_views_per_slice= 300;
    
    total_number_of_views = length(x_pos)*number_of_views_per_slice;
    
    program_name = "\high_res_dev";
    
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
    mkdir(Out_folder+program_name+"\libraryTransport\_rels")

    %head.xm;.rels
    % copyfile("static_files\head.xml.rels",Out_folder+program_name+"\libary_Transport\_rels")

    % InspectionProgramId = id_generator();
    InspectionProgramId = "2ed0dec6-01df-4ae4-a37a-6041062db56f";


    head_rels = fopen(Out_folder+program_name+"\libraryTransport\_rels\head.xml.rels","w");
    fprintf(head_rels,'<?xml version="1.0" encoding="utf-8"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Type="http://schemas.m-xt.com/libraryTransport/v1/relationships/program" '); %clear
    fprintf(head_rels,'Target="/libraryTransport/program%s/program.xml" ',InspectionProgramId);
    fprintf(head_rels,'Id="re%s" /><Relationship Type="http://schemas.m-xt.com/libraryTransport/v1/relationships/acqSequence" ',InspectionProgramId);
    fprintf(head_rels,'Target="/libraryTransport/program%s/acqseq20250812_112832.xml" Id="re%s20250812_112832"/> ',InspectionProgramId,InspectionProgramId);
    fprintf(head_rels,'<Relationship Type="http://schemas.m-xt.com/libraryTransport/v1/relationships/changeLog" Target="/libraryTransport/program%s/changeLog.xml" ',InspectionProgramId);
    fprintf(head_rels,'Id="re%schangeLog" /></Relationships>',InspectionProgramId);
    %%%mot tested, do tests
    


    copyfile("static_files\head.xml",Out_folder+program_name+"\libraryTransport")
    
    %\libaryTransport\programd310ea80-1f91-4955-9044-d921210e1c4

   
    ItemTreeRootId =id_generator();

    mkdir(Out_folder+program_name+"\libraryTransport\program"+InspectionProgramId)
    % copyfile("static_files\changeLog.xml",Out_folder+program_name+"\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f")
    
    
    %% Create acuseq XML

    %creating file
    acusec = fopen(Out_folder+program_name+"\libraryTransport\program"+InspectionProgramId+"\acqseq20250812_112832.xml","w");
    
    %intro
    fprintf(acusec, '<?xml version="1.0"?>  \r\n');
    fprintf(acusec, '<AcqSequence xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" CompilerVersion="1.2" CompilerType="Automatic" InspectionProgramId="%s" InspectionProgramVersion="3" CreatedBySystem="XT3Plus-4325" CreationTime="2025-08-12T11:48:32.3659028+02:00">  \r\n',InspectionProgramId);
    fprintf(acusec, '  <Stages>  \r\n');
    fprintf(acusec, '    <AcqSequenceStage Locked="false">  \r\n');
    fprintf(acusec, '      <Steps>  \r\n');

    %Acqsteps

    acqstep_num = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice

            item_id(acqstep_num,:) = id_generator();

            acq_implementation(acqstep_num) = "HIGH_RES_VIEW_"+ int2str(acqstep_num);  %<---------------------------------------------------to fill in 

            fprintf(acusec, '        <AcqStep AcquisitionOrder="%d" Id="%d" AcqImplementationId="%s" Mandatory="false">  \r\n', ...
                acqstep_num, acqstep_num, acq_implementation(acqstep_num));
            fprintf(acusec, '          <AxisTupel xsi:type="XYZABCPosition" X="%.15f" Y="%.15f" Z="%.15f" A="%.15f" B="%.15f" C="0" />  \r\n', ...
                x_pos(slices), y_pos, z_pos, 300 / number_of_views_per_slice * view_index - 150, b_pos);
            fprintf(acusec, '          <Items>  \r\n');
            fprintf(acusec, '            <ItemRelation ItemId="%s" />  \r\n', item_id(acqstep_num, :));
            fprintf(acusec, '          </Items>  \r\n');
            fprintf(acusec, '        </AcqStep>  \r\n');

            acqstep_num = acqstep_num +1;
        end
    end

    %verse
    fprintf(acusec, '      </Steps>  \r\n');
    fprintf(acusec, '      <DependsOnItemIds />  \r\n');
    fprintf(acusec, '    </AcqSequenceStage>  \r\n');
    fprintf(acusec, '  </Stages>  \r\n');
    
    %acqimplementations

    fprintf(acusec, '  <AcqImplementations>  \r\n');

    implementation_num = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice
            fprintf(acusec, '    <AcqImplementation Id="%s" Name="%s">  \r\n', ...
                acq_implementation(implementation_num), acq_implementation(implementation_num));
            fprintf(acusec, '      <MachineGeometry xsi:type="PerspectiveGeometry">  \r\n');
            fprintf(acusec, '        <Description>  \r\n');
            fprintf(acusec, '          <EntryWindowSize>  \r\n');
            fprintf(acusec, '            <Width>135.46666666666664</Width>  \r\n');
            fprintf(acusec, '            <Height>76.199999999999989</Height>  \r\n');
            fprintf(acusec, '          </EntryWindowSize>  \r\n');
            fprintf(acusec, '          <MMPerPixel>  \r\n');
            fprintf(acusec, '            <Width>1</Width>  \r\n');
            fprintf(acusec, '            <Height>1</Height>  \r\n');
            fprintf(acusec, '          </MMPerPixel>  \r\n');
            fprintf(acusec, '          <DetectorPixels>  \r\n');
            fprintf(acusec, '            <Width>1536</Width>  \r\n');
            fprintf(acusec, '            <Height>864</Height>  \r\n');
            fprintf(acusec, '          </DetectorPixels>  \r\n');
            fprintf(acusec, '          <BorderSize>50</BorderSize>  \r\n');
            fprintf(acusec, '          <ObjectDetectorDistance>165</ObjectDetectorDistance>  \r\n');
            fprintf(acusec, '          <ZAxis>-1.6000</ZAxis>  \r\n');
            fprintf(acusec, '          <DetectorAxis>  \r\n');
            fprintf(acusec, '            <X>0</X>  \r\n');
            fprintf(acusec, '            <Y>0</Y>  \r\n');
            fprintf(acusec, '          </DetectorAxis>  \r\n');
            fprintf(acusec, '          <TableOffset>  \r\n');
            fprintf(acusec, '            <X>0</X>  \r\n');
            fprintf(acusec, '            <Y>0</Y>  \r\n');
            fprintf(acusec, '          </TableOffset>  \r\n');
            fprintf(acusec, '        </Description>  \r\n');
            fprintf(acusec, '      </MachineGeometry>  \r\n');
            fprintf(acusec, '    </AcqImplementation>  \r\n');
            implementation_num = implementation_num + 1;
        end 
    end

    fprintf(acusec, '  </AcqImplementations>  \r\n');
    fprintf(acusec, '  <AcqStepGroups />  \r\n');
    fprintf(acusec, '</AcqSequence>');

    %% Create program XML
    
    program_xml = fopen(Out_folder+program_name+"\libraryTransport\program"+InspectionProgramId+"\program.xml","w");
    
    %intro
    fprintf(program_xml, '<?xml version="1.0"?>  \r\n');
    fprintf(program_xml, '<InspectionProgram xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" Name="%s" Version="3" FormatVersion="5.0" Id="%s" ItemTreeRootId="%s">  \r\n',extractAfter(program_name,1),InspectionProgramId,ItemTreeRootId);
    fprintf(program_xml, '  <ItemTreeRoot Name="_%s" Id="%s" ItemType="Board" Bounds="-871.902999999999,-276.802246093749,0,1536.00000012207,864.000244093749,1.6">  \r\n',  extractAfter(program_name,1), ItemTreeRootId);
    fprintf(program_xml, '    <Childs>  \r\n');
    fprintf(program_xml, '      <InspectionItemGroup Name="1" Id="483677f5-b8f8-4f85-a79f-61e952acc3f5" ItemType="Module" Bounds="-871.402999999998,-276.302246093748,0,1535.00000012206,863.000244093746,1.6">  \r\n');
    fprintf(program_xml, '        <Childs>  \r\n');
    fprintf(program_xml, '          <InspectionItemGroup Name="Dummy" Id="b9566eab-db03-4ecf-8391-0005846988da" ItemType="Device" Bounds="-767.499999999998,-431.500122093748,0,1535.00000012206,863.000244093746,0" Transform="1,0,0,0,0,1,0,0,0,0,1,0,-103.903,155.197876,0,1">  \r\n');
    fprintf(program_xml, '            <Childs>  \r\n');

    %inspection_items
    layer_id = id_generator();

    gu_id_2 =id_generator();

    gu_id_3 = id_generator();
   
    inspection_index = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice

            % inspection_id(inspection_index,:) = id_generator();

            gu_id(inspection_index,:) = id_generator();

            fprintf(program_xml, '              <InspectionItem Name="Dummy" Id="%s" ItemType="Item" Bounds="-767.999999999997,-430.999999999998,0,1534.99999999999,862.999999999996,0" Transform="1,0,0,0,0,1,0,0,0,0,1,0,-103.402755737306,154.697753906251,0,1" LayerId="%s">  \r\n', item_id(inspection_index,:), layer_id);
            fprintf(program_xml, '                <ExecutionConditions />  \r\n'); %<<lehet vissza kell állítani
            fprintf(program_xml, '                <CommandIds>  \r\n');
            fprintf(program_xml, '                  <guid>%s</guid>  \r\n', gu_id(inspection_index,:));
            fprintf(program_xml, '                  <guid>%s</guid>  \r\n', gu_id_2);
            fprintf(program_xml, '                  <guid>%s</guid>  \r\n', gu_id_3);
            fprintf(program_xml, '                </CommandIds>  \r\n');
            fprintf(program_xml, '              </InspectionItem>  \r\n');
            inspection_index = inspection_index+1;
        end 
    end

    fprintf(program_xml, '            </Childs>  \r\n');
    fprintf(program_xml, '          </InspectionItemGroup>  \r\n');
    fprintf(program_xml, '        </Childs>  \r\n');
    fprintf(program_xml, '      </InspectionItemGroup>  \r\n');
    fprintf(program_xml, '    </Childs>  \r\n');
    fprintf(program_xml, '  </ItemTreeRoot>  \r\n');

    %Inspection Commands

    fprintf(program_xml, '  <InspectionCommands>  \r\n');

    acq_command_index =1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice

            AcqTypeSpecId(acq_command_index, :) = id_generator();

            fprintf(program_xml, '    <AcqCommand Name="Dummy" Id="%s" VoiSize="1,1,0" AcqTypeSpecId="%s">  \r\n', gu_id(acq_command_index,:),AcqTypeSpecId(acq_command_index,:));
            fprintf(program_xml, '      <CommandType>Acq</CommandType>  \r\n');
            fprintf(program_xml, '    </AcqCommand>  \r\n');

            if acq_command_index ==1
                fprintf(program_xml, '    <AlgCommand Name="Dummy" Id="%s">  \r\n', gu_id_2);
                fprintf(program_xml, '      <CommandType>Alg</CommandType>  \r\n');
                fprintf(program_xml, '      <AlgorithmAction AlgorithmName="Dummy" AlgorithmVersion="5.0.0.0" />  \r\n');
                fprintf(program_xml, '    </AlgCommand>  \r\n');
                fprintf(program_xml, '    <AlgCommand Name="Dummy" Id="%s">  \r\n', gu_id_3);
                fprintf(program_xml, '      <CommandType>Clf</CommandType>  \r\n');
                fprintf(program_xml, '      <AlgorithmAction AlgorithmName="Dummy" AlgorithmVersion="5.0.0.0" />  \r\n');
                fprintf(program_xml, '    </AlgCommand>  \r\n');
            end

            acq_command_index = acq_command_index+1;

        end
    end

    fprintf(program_xml, '  </InspectionCommands>  \r\n');

    %AcqTypeSpecs

    fprintf(program_xml, '  <AcqTypeSpecs>  \r\n');

    AcqTypeSpecs_index = 1;

    for slices = 1:length(x_pos)
        for view_index = 1:number_of_views_per_slice
            
            fprintf(program_xml, '    <AcqTypeSpec Name="%s" Id="%s" ViewKind="Xray" />  \r\n', acq_implementation(AcqTypeSpecs_index),AcqTypeSpecId(AcqTypeSpecs_index,:));
          
            AcqTypeSpecs_index = AcqTypeSpecs_index+1;

        end
    end

    fprintf(program_xml, '  </AcqTypeSpecs>  \r\n');

    %Layers

    fprintf(program_xml, '  <Layers>  \r\n');
    fprintf(program_xml, '    <Layer Name="Bottom" Id="%s" />  \r\n', layer_id);
    fprintf(program_xml, '  </Layers>  \r\n');

    %HeadProperties

    fprintf(program_xml, '  <HeadProperties>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="ImageBorder">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:string">50</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="SequenceOptimizationMethod">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:int">0</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="ViewOptimizationMethod">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:int">0</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="OptimizationLevel">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:int">0</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="Prioritization">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:int">0</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="IsolateModules">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:boolean">true</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="GroupStacks">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:boolean">true</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="GroupVolumes">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:boolean">true</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '    <InspectionProgramProperty Key="ExpectedCycleTime">  \r\n');
    fprintf(program_xml, '      <Value xsi:type="xsd:string">10.65</Value>  \r\n');
    fprintf(program_xml, '    </InspectionProgramProperty>  \r\n');
    fprintf(program_xml, '  </HeadProperties>  \r\n');
    fprintf(program_xml, '  <InspectionVariants />  \r\n');
    fprintf(program_xml, '</InspectionProgram>');

    %% change logs

    change_xml = fopen(Out_folder + program_name + "\libraryTransport\program"+InspectionProgramId+"\changeLog.xml", "w");

    fprintf(change_xml, '<?xml version="1.0"?>  \r\n');
    fprintf(change_xml, '<ChangeLog xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" InspectionProgramId="%s" InspectionProgramVersion="3">  \r\n', InspectionProgramId);
    fprintf(change_xml, '  <ChangeRecords>  \r\n');
    fprintf(change_xml, '    <TeachAndGoRecord Name="2025-08-12 11:34:41.844" ChangeRecordType="TeachAndGoCommand" AffectedId="%s" TimeStamp="2025-08-12T11:34:41.8444318+02:00" />  \r\n',InspectionProgramId);
    fprintf(change_xml, '    <SaveInspectionProjectRecord Name="%s" ChangeRecordType="SaveCommand" AffectedId="%s" TimeStamp="2025-08-12T11:48:32.3858119+02:00" Version="3" />  \r\n', extractAfter(program_name,1),InspectionProgramId);
    fprintf(change_xml, '  </ChangeRecords>  \r\n');
    fprintf(change_xml, '</ChangeLog>');

    fclose(change_xml);
    fclose(program_xml);
    fclose(acusec);
    fclose(head_rels);


function guid = id_generator()
    guid = char(java.util.UUID.randomUUID());
end