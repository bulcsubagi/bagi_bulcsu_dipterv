clear;
clc;

xml_A_path = "C:\Users\Bulcsu's framework\Desktop\oskola\S11\bagi_bulcsu_dipterv\nordson_files\LEGO_0812\LEGO_0812\libraryTransport\programd310ea80-1f91-4955-9044-d921210e1c4f\acqseq20250812_114832.xml";
xml_B_path = "C:\Users\Bulcsu's framework\Desktop\oskola\S11\bagi_bulcsu_dipterv\nordson_files\outputs\generated_test_001\libary_Transport\programd310ea80-1f91-4955-9044-d921210e1c4f\acqseq20250812_112832.xml";

xml_A = readstruct(xml_A_path);
xml_B = readstruct(xml_B_path);