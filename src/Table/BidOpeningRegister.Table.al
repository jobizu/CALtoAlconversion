table 70173 "Bid Opening Register"
{

    fields
    {
        field(1; Code; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;

            trigger OnValidate()
            begin
                IF Code<>'' THEN
                  BEGIN

                    ProcurementSetup.TESTFIELD("Bid Opening Nos");
                    NoMgt.TestManual(ProcurementSetup."Bid Opening Nos");
                     "No. Series":=''
                END;
            end;
        }
        field(2; "IFS Code"; Code[30])
        {
            TableRelation = if ("Opening Type" = const(IFS)) "Standard Purchase Code".Code where(Status = const(Released)) else if ("Opening Type" = const(IFP)) "Request For Information".Code;
            DataClassification = ToBeClassified;
            Caption = 'IFS/IFP Code';

            trigger OnValidate()
            begin
                IF "Opening Type"="Opening Type"::IFS THEN BEGIN
                IFS.RESET;
                IFS.SETRANGE(Code,"IFS Code");
                IF IFS.FINDSET THEN BEGIN
                  VALIDATE("Appointed Bid Opening Com",IFS."Bid Opening Committe");
                  "Primary Region":=IFS."Requesting Region";
                 "Bid Envelop Type":=IFS."Bid Envelop Type";
                 "Tender Name":=IFS."Tender Name";
                 Description:='Bidder Opening Register for Tender: '+IFS.Code;
                 "Bid Opening Date":=TODAY;
                 "Bid Opening Start Time":=TIME;
                 "Bid Opening End Date":=IFS."Bid Opening Date";
                 "Bid Opening Venue":=IFS."Bid Opening Venue";
                 "Tender Evaluation Deadline":=CALCDATE(ProcurementSetup."Default Tender Evaluation Peri","Bid Opening Date");
                 "Document Status":="Document Status"::Active;
                 BidSecurity.RESET;
                 BidSecurity.SETRANGE("IFS Code","IFS Code");
                 IF BidSecurity.FINDSET THEN BEGIN
                 "Required Bid Security Amount":=BidSecurity."Security Amount (LCY)";
                   END;
                 "Pre-bid Purchaser Code":=IFS."Purchaser Code";

                END;
                END ELSE BEGIN
                  RequestForInformation.RESET;
                RequestForInformation.SETRANGE(Code,"IFS Code");
                IF RequestForInformation.FINDSET THEN
                  Description:=RequestForInformation.Description +' Opening';
                "Bid Opening Date":=TODAY;
                "Bid Opening Start Time":= TIME;
                //"Primary Region":=RequestForInformation."Responsibility Centre";
                //"Appointed Bid Opening Com":=RequestForInformation."Evaluation Committee";


                END;
            end;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Tender Name"; Text[250])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(5; "Bid Opening Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(6; "Bid Opening Start Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; "Bid Opening End Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "Bid Opening End Time"; Time)
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Pre-bid Purchaser Code"; Code[30])
        {
            TableRelation = "Salesperson/Purchaser";
            DataClassification = ToBeClassified;
        }
        field(10; "No. of Intention To Bid Vendor"; Integer)
        {
            FieldClass = FlowField;
            CalcFormula = count("Bid Opening Register Line" where(Code = field(Code)));
            Editable = false;
        }
        field(11; "No. of Submitted Bids"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(12; "No. Series"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Created By"; Code[50])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(14; "Created Date"; Date)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(15; "Created Time"; Time)
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(16; "Primary Region"; Code[30])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(17; "Appointed Bid Opening Com"; Code[20])
        {
            TableRelation = "IFS Tender Committee"."Document No.";
            DataClassification = ToBeClassified;
            Description = 'Appointed Bid Opening Committee';

            trigger OnValidate()
            begin
                IFSTenderCommitte.RESET;
                IFSTenderCommitte.SETRANGE("Document No.","Appointed Bid Opening Com");
                IF IFSTenderCommitte.FINDSET THEN BEGIN
                REPEAT
                BidCommitte.INIT;
                BidCommitte."Document No.":=Code;
                BidCommitte."Line No":=IFSTenderCommitte."Line No";
                BidCommitte."Appointed Bid Opening Com":="Appointed Bid Opening Com";
                BidCommitte."Role Type":=IFSTenderCommitte.Role;
                BidCommitte."Member No.":=IFSTenderCommitte."Member No.";
                BidCommitte."Member Name":=IFSTenderCommitte."Member Name";
                BidCommitte.Designation:=IFSTenderCommitte.Designation;
                BidCommitte."ID/Passport No":=IFSTenderCommitte."ID/Passport No";
                BidCommitte."Tax Registration (PIN) No.":=IFSTenderCommitte."Tax Registration (PIN) No.";
                BidCommitte.Email:=IFSTenderCommitte."Member Email";
                BidCommitte."Telephone No.":=IFSTenderCommitte."Telephone No.";
                BidCommitte."Staff  No.":=IFSTenderCommitte."Staff  No.";
                BidCommitte."IFS Code":="IFS Code";
                BidCommitte.INSERT(TRUE);

                UNTIL IFSTenderCommitte.NEXT=0;
                END;
            end;
        }
        field(18; "Bid Envelop Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = '1-Envelop,2-Envelop';
            OptionMembers = "1-Envelop","2-Envelop";
            Editable = false;
        }
        field(19; "Bid Unsealing Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Technical Opening,Financial Opening';
            OptionMembers = "Technical Opening","Financial Opening";
        }
        field(20; "Final Opening Done"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Tender Evaluation Deadline"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(22; "Bid Register No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(23; "Required Bid Security Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
            Caption = 'Required Bid Security Amount (LCY)';
            Description = 'Required Bid Security Amount (LCY)';
        }
        field(24; "Bid Opening Venue"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(25; "Document Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Active,Cancelled';
            OptionMembers = Active,Cancelled;
        }
        field(26; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Posted By"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Posted Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(29; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Technical,Finance';
            OptionMembers = Technical,Finance;
        }
        field(30; "Opening Person 1"; Code[60])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Document No.",Code);
                BidCommitte.SETRANGE("Nominated Bid Opening",BidCommitte."Nominated Bid Opening"::"Member 1");
                IF BidCommitte.FINDSET THEN BEGIN
                  IF BidCommitte."Opening Person 1"<>"Opening Person 1" THEN
                    ERROR('The Code doesnt match the Secret Code sent to your email %1',BidCommitte.Email);
                  END;
            end;
        }
        field(31; "Opening Person 2"; Code[60])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Document No.",Code);
                BidCommitte.SETRANGE("Nominated Bid Opening",BidCommitte."Nominated Bid Opening"::"Member 2 ");
                IF BidCommitte.FINDSET THEN BEGIN
                  IF BidCommitte."Opening Person 2"<>"Opening Person 2" THEN
                    ERROR('The Code doesnt match the Secret Code sent to your email %1',BidCommitte.Email);
                  END;
            end;
        }
        field(32; "Opening Person 3"; Code[60])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Document No.",Code);
                BidCommitte.SETRANGE("Nominated Bid Opening",BidCommitte."Nominated Bid Opening"::"Member 3");
                IF BidCommitte.FINDSET THEN BEGIN
                  IF BidCommitte."Opening Person 3"<>"Opening Person 3" THEN
                    ERROR('The Code doesnt match the Secret Code sent to your email %1',BidCommitte.Email);
                  END;
            end;
        }
        field(33; "Opening Person 4"; Code[60])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Document No.",Code);
                BidCommitte.SETRANGE("Nominated Bid Opening",BidCommitte."Nominated Bid Opening"::"Member 4");
                IF BidCommitte.FINDSET THEN BEGIN
                  IF BidCommitte."Opening Person 4"<>"Opening Person 4" THEN
                    ERROR('The Code doesnt match the Secret Code sent to your email %1',BidCommitte.Email);
                  END;
            end;
        }
        field(34; "Approval Status"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Open,Pending Approval,Released';
            OptionMembers = Open,"Pending Approval",Released;
            Editable = false;
        }
        field(35; "Tender Bids Code"; Code[10])
        {
            TableRelation = "Tender Bids"."Requisition No";
            DataClassification = ToBeClassified;
        }
        field(36; "Tender Number"; Code[100])
        {
            TableRelation = "Procurement Request".No;
            DataClassification = ToBeClassified;
        }
        field(37; "Opening Person 5"; Code[60])
        {
            ExtendedDatatype = Masked;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                BidCommitte.RESET;
                BidCommitte.SETRANGE("Document No.",Code);
                BidCommitte.SETRANGE("Nominated Bid Opening",BidCommitte."Nominated Bid Opening"::"Member 4");
                IF BidCommitte.FINDSET THEN BEGIN
                  IF BidCommitte."Opening Person 4"<>"Opening Person 4" THEN
                    ERROR('The Code doesnt match the Secret Code sent to your email %1',BidCommitte.Email);
                  END;
            end;
        }
        field(43; "Job No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(44; "Job Task No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(45; "Total Engineer Estimates"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Job Planning Line"."Total Cost (LCY)" where("Job No." = field("Job No")));
            Editable = false;
        }
        field(46; "Opening Type"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'IFS,IFP';
            OptionMembers = IFS,IFP;
        }
        field(47; "Tender Number1"; Text[50])
        {
            DataClassification = ToBeClassified;
            Caption = '<Tender Number>';
        }
    }
    keys
    {
        key(Key1; Code)
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        IFS: Record "Standard Purchase Code";
        IFSTenderCommitte: Record "IFS Tender Committee Member";
        BidCommitte: Record "Bid Opening Tender Committee";
        BidSecurity: Record "IFS Securities";
        RequestForInformation: Record "Request For Information";

    trigger OnInsert()
    begin
        IF Code='' THEN BEGIN
        ProcurementSetup.GET;
        ProcurementSetup.TESTFIELD("Bid Opening Nos");
        if Code = '' then begin
            "No. Series" := ProcurementSetup."Bid Opening Nos";
            if NoMgt.AreRelated(ProcurementSetup."Bid Opening Nos", xRec."No. Series") then
                "No. Series" := xRec."No. Series";
            Code := NoMgt.GetNextNo("No. Series", 0D);
        end else
            NoMgt.TestManual(ProcurementSetup."Bid Opening Nos");
        END;

        "Created By":=USERID;
        "Created Date":=TODAY;
        "Created Time":=TIME;
    end;
}
