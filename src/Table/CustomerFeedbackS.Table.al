table 56200 "Customer FeedbackS"
{

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; "Customer Name"; Text[250])
        {
        }
        field(3; "Feedback Date"; Date)
        {
        }
        field(4; Description; Text[250])
        {
        }
        field(5; "Action"; Text[250])
        {
        }
        field(6; "Created By"; Code[100])
        {
            Editable = false;
        }
        field(7; "Date created"; Date)
        {
            Editable = false;
        }
        field(8; "Time created"; Time)
        {
            Editable = false;
        }
        field(9; "No. Series"; Code[10])
        {
        }
        field(10; Gender; Option)
        {
            DataClassification = ToBeClassified;
            OptionMembers = " ",Male,Female;
        }
        field(11; Age; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; Organization; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(13; Email; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Phone No"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(15; Reception; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Reception at the Gate';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(16; "Prompt Services"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Prompt Services to Customers at the reception area';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(17; "Reception Facilities"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Reception Area Facilities(Comfort)';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(18; Professionalism; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Professionalism & Courtesy of Staff';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(19; "General Presentation"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'General Presentation & Honesty of staff';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(20; Efficiency; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Efficiency with the service provided';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(21; Quality; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Quality of Advice/Information Provided';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(22; Knowledge; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Knowledge of Staff on KEMRI products and services';
            OptionMembers = " ",Satisfied,Neutral,Dissatisfied;
        }
        field(23; "Recommendation Likelihood"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'How Likely are you to recommend KEMRI products/services to another person?';
            OptionMembers = " ",Likely,"Not Sure",Unlikely;
        }
        field(24; "Services Sought"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Which Kind of Service/Product were you seeking/accessing at KEMRI?';
            OptionMembers = " ",Diagnostic,Payments,Procurement,Scientific,"Academic/Attachments/Trainings",Informational,"Others(Specify)";
        }
        field(25; "Any Problems"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Did you experience any problems with our products or Services';
            OptionMembers = " ",YES,NO;
        }
        field(26; "Overall satisfaction"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Overall, how satisfied areyou with the service/products provided?';
            OptionMembers = " ","Extremely Satisfied",Satisfied,Somewhat,Unsatisfied,"Extremely Unsatisfied";
        }
        field(27; Comments; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(28; Improvement; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'How can we improve on our services?';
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
        NoSetup: Record "Crm General Setup.";
        NoSeriesMgt: Codeunit "No. Series";

    trigger OnInsert()
    begin
        IF No = '' THEN
        BEGIN
          NoSetup.GET;
          NoSetup.TESTFIELD(NoSetup."Customer Feedback Nos");
          if No = '' then begin
              "No. Series" := NoSetup."Customer Feedback Nos";
              if NoSeriesMgt.AreRelated(NoSetup."Customer Feedback Nos", xRec."No. Series") then
                  "No. Series" := xRec."No. Series";
              No := NoSeriesMgt.GetNextNo("No. Series", 0D);
          end else
              NoSeriesMgt.TestManual(NoSetup."Customer Feedback Nos");
        END;
        "Created By" := USERID;
        "Date created" := TODAY;
        "Time created" := TIME;
        "Feedback Date" := TODAY;
    end;
}
