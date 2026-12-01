table 69224 "Training Evaluation Header"
{

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; Name; Text[200])
        {
        }
        field(3; "Department Code"; Code[30])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(3));

            trigger OnValidate()
            begin
                DimVal.RESET;
                DimVal.SETRANGE(DimVal.Code,"Department Code");
                IF DimVal.FIND('-') THEN
                "Department Name" := DimVal.Name;
            end;
        }
        field(4; "Training Code"; Code[30])
        {
            TableRelation = "Training Requests".Code;

            trigger OnValidate()
            begin
                //Course.RESET;
                IF Course.GET("Training Code") THEN
                BEGIN
                  "Training Description" := Course.Description;
                  "Start Date" := Course."Actual Start Date";
                  "End Date" := Course."Actual End Date";
                END;
            end;
        }
        field(5; "Training Description"; Text[50])
        {
        }
        field(6; "No. Series"; Code[20])
        {
        }
        field(7; "Start Date"; Date)
        {
        }
        field(8; "End Date"; Date)
        {
        }
        field(9; Comments; Text[250])
        {
        }
        field(10; "Department Name"; Text[30])
        {
        }
        field(11; "What did you Learn"; Text[250])
        {
        }
        field(12; "What did you not undestand"; Text[250])
        {
        }
        field(13; "Emp No."; Code[20])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin
                IF HRRec.GET("Emp No.") THEN
                BEGIN
                  Name := HRRec."First Name" + ' '+ HRRec."Last Name";
                  "Department Code" := HRRec."Global Dimension 1 Code";
                  VALIDATE("Department Code");
                END;
            end;
        }
        field(14; Submitted; Boolean)
        {
        }
        field(17; "Supervisor's Remarks"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(18; Challenges; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(19; "Course content"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Did the course content meet your needs';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(20; "Training Gaps"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Presentation match"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Did the presentation match the descriptionin course content';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(22; Objectives; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Training Objectives Achieved?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Training Gaps Adressed?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Any Challenge Encountered?"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(26; "Topics delivered as stated"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Were topics delivered as stated in the course time-table';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(27; "Material Relevance"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Were Textbooks/Materials/Handouts relevant to the course';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(28; "Adequate training aids"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Were there adequate training aids & equipment';
            OptionCaption = ' ,Yes,No';
            OptionMembers = " ",Yes,No;
        }
        field(29; "Comments About the Facilitator"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Knowledge and adherence"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Knowledge and adherence to the subject matter';
            OptionCaption = ' ,Poor,Fair,Good,Very Good,Excellent';
            OptionMembers = " ",Poor,Fair,Good,"Very Good",Excellent;
        }
        field(31; "Preparation for each class"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = ' ,Poor,Fair,Good,Very Good,Excellent';
            OptionMembers = " ",Poor,Fair,Good,"Very Good",Excellent;
        }
        field(32; "Communicated material"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Communicated material effectively';
            OptionCaption = ' ,Poor,Fair,Good,Very Good,Excellent';
            OptionMembers = " ",Poor,Fair,Good,"Very Good",Excellent;
        }
        field(33; "Responded well"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Responded well to participants questions';
            OptionCaption = ' ,Poor,Fair,Good,Very Good,Excellent';
            OptionMembers = " ",Poor,Fair,Good,"Very Good",Excellent;
        }
        field(34; "Positive rapport"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Established positive rapport with participants';
            OptionCaption = ' ,Poor,Fair,Good,Very Good,Excellent';
            OptionMembers = " ",Poor,Fair,Good,"Very Good",Excellent;
        }
        field(35; "Give suggestions"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }

    var
        HRSetup: Record "Human Resources Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Course: Record "Training Requests";
        DimVal: Record "Dimension Value";
        HRRec: Record Employee;

    trigger OnInsert()
    begin

        IF No = '' THEN BEGIN
          HRSetup.GET();
          HRSetup.TESTFIELD(HRSetup."Training Evaluation Nos");
          if No = '' then begin
              "No. Series" := HRSetup."Training Evaluation Nos";
              if NoSeriesMgt.AreRelated(HRSetup."Training Evaluation Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(HRSetup."Training Evaluation Nos");
        END;
    end;
}
