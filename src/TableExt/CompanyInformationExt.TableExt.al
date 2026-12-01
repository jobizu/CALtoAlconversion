tableextension 50013 "Company Information Ext" extends "Company Information"
{
    fields
    {
        field(50000; "Tel Phone"; Code[30])
        {
        }
        field(50001; Hotline; Code[30])
        {
        }
        field(50002; "Country/Region Name"; Text[50])
        {
        }
        field(59000; "N.S.SF. No."; Code[20])
        {
        }
        field(59001; "N.H.I.F No."; Code[20])
        {
        }
        field(59003; RubberStamp; Blob)
        {
            Caption = 'Picture';
            Subtype = Bitmap;
        }
        field(59008; "Pin No"; Text[30])
        {
        }
        field(59011; "Core Values"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(70000; "Procurement Support E-mail"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(70001; "Administrator Email"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(80000; Vision; Text[255])
        {
            DataClassification = ToBeClassified;
            Description = 'SPM';
        }
        field(80001; Mission; Text[255])
        {
            DataClassification = ToBeClassified;
            Description = 'SPM';
        }
        field(80002; Motto; Text[255])
        {
            DataClassification = ToBeClassified;
            Description = 'SPM';
        }
        field(80003; "Headed By"; Text[255])
        {
            TableRelation = "Company Jobs";
            DataClassification = ToBeClassified;
            Description = 'SPM';
        }
        field(80004; "Current Head"; Text[255])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;
            Description = 'SPM';
        }
    }
}
