table 69028 "Hr Leave"
{

    fields
    {
        field(1; "No."; Code[20])
        {
        }
        field(2; "Document Type"; Option)
        {
            Caption = 'Document Type';
            OptionCaption = 'Quote,Order,Invoice,Credit Memo,Blanket Order,Return Order,Store Requisition,Purchase Requisition,Leave Application,Imprest Memo';
            OptionMembers = Quote,"Order",Invoice,"Credit Memo","Blanket Order","Return Order","Store Requisition","Purchase Requisition","Leave Application","Imprest Memo";
        }
        field(3; "Leave Type"; Code[20])
        {
            TableRelation = "Leave Types";

            trigger OnValidate()
            begin

                IF LeaveTypes.GET("Leave Type") THEN BEGIN
                Description:=LeaveTypes.Description;

                Empl.GET("Request-By No.");

                Empl.SETRANGE(Empl."Date Filter",0D,Date);
                IF "Leave Type"='ANNUAL' THEN
                Empl.CALCFIELDS(Empl."Annual Leave Days");
                //MESSAGE('%1',Empl."Annual Leave Days");

                "Balance Brought Foward":=Empl."Annual Leave Days";

                END;
            end;
        }
        field(4; "No. Of Days"; Decimal)
        {
            MinValue = 0;

            trigger OnValidate()
            begin
                IF "No. Of Days">"Balance Brought Foward" THEN
                 ERROR('You cannot request Leave days exceeding your Leave Balance.Please Check or confirm your balance with HR!');
                 "Balance Carried Foward":="Balance Brought Foward"-"No. Of Days";
            end;
        }
        field(5; "From Date"; Date)
        {
        }
        field(6; "To Date"; Date)
        {
        }
        field(7; "Balance Brought Foward"; Decimal)
        {
            DecimalPlaces = 2 : 2;
        }
        field(8; "Balance Carried Foward"; Decimal)
        {
            DecimalPlaces = 2 : 2;
        }
        field(9; "Leave Posted"; Boolean)
        {
        }
        field(10; "Leave Posted By"; Code[50])
        {
        }
        field(11; "Leave Posting Date"; Date)
        {
        }
        field(12; "Leave Posting Time"; Time)
        {
        }
        field(13; Description; Text[30])
        {
        }
        field(14; "Request-By No."; Code[10])
        {
            TableRelation = Employee."No.";

            trigger OnValidate()
            begin


                //CAW 240908 EALAYER
                RecEmp.GET("Request-By No.");
                "Request-By Name":=RecEmp.FullName;
                "Shortcut Dimension 1 Code":=RecEmp."Global Dimension 1 Code";
                "Shortcut Dimension 2 Code":=RecEmp."Global Dimension 2 Code";


                TESTFIELD(Status,Status::Open);
            end;
        }
        field(15; "Request-By Name"; Text[50])
        {
            Editable = false;
        }
        field(16; "Requester ID"; Code[50])
        {
            TableRelation = User."User Name";
            ValidateTableRelation = false;
            TestTableRelation = false;
            Editable = true;
        }
        field(17; Status; Option)
        {
            Caption = 'Status';
            OptionCaption = 'Open,Released,Pending Approval,Pending Prepayment';
            OptionMembers = Open,Released,"Pending Approval","Pending Prepayment";
            Editable = true;
        }
        field(18; "Responsibility Center"; Code[10])
        {
            TableRelation = "Responsibility Center";
            Caption = 'Responsibility Center';

            trigger OnValidate()
            begin
                TESTFIELD(Status,Status::Open);
            end;
        }
        field(19; Date; Date)
        {
        }
        field(20; "Shortcut Dimension 1 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(1));
            Caption = 'Shortcut Dimension 1 Code';
            CaptionClass = '1,2,1';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(1,"Shortcut Dimension 1 Code");
            end;
        }
        field(21; "Shortcut Dimension 2 Code"; Code[20])
        {
            TableRelation = "Dimension Value".Code where("Global Dimension No." = const(2));
            Caption = 'Shortcut Dimension 2 Code';
            CaptionClass = '1,2,2';

            trigger OnValidate()
            begin
                ValidateShortcutDimCode(2,"Shortcut Dimension 2 Code");
            end;
        }
        field(480; "Dimension Set ID"; Integer)
        {
            TableRelation = "Dimension Set Entry";
            Caption = 'Dimension Set ID';
            Editable = false;

            trigger OnLookup()
            begin
                ShowDocDim;
            end;
        }
        field(3978; Test; Code[20])
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.")
        {
            Clustered = true;
        }
    }

    var
        "......New Var............": Integer;
        RecEmp: Record Employee;
        Users: Record User;
        DefDim: Record "Default Dimension";
        TempDimensionSetEntry: Record "Dimension Set Entry";
        UserSetup: Record "User Setup";
        HRSetup: Record "Human Resources Setup";
        BeneficiaryRec: Record Customer;
        LeaveTypes: Record "Leave Types";
        Empl: Record Employee;
        Jobs: Record Job;
        DimMgt: Codeunit DimensionManagement;
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        UserSetupMgt: Codeunit "User Setup Management";

    local procedure ValidateShortcutDimCode(FieldNumber: Integer; var ShortcutDimCode: Code[20])
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        DimMgt.ValidateShortcutDimValues(FieldNumber,ShortcutDimCode,"Dimension Set ID");
        IF "No." <> '' THEN
          MODIFY;

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          //IF PurchLinesExist THEN
            //UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;

    procedure ShowDocDim()
    var
        OldDimSetID: Integer;
    begin
        OldDimSetID := "Dimension Set ID";
        "Dimension Set ID" :=
          DimMgt.EditDimensionSet2(
            "Dimension Set ID",STRSUBSTNO('%1 %2',"Document Type","No."),
            "Shortcut Dimension 1 Code","Shortcut Dimension 2 Code");

        IF OldDimSetID <> "Dimension Set ID" THEN BEGIN
          MODIFY;
          //IF PurchLinesExist THEN
            //UpdateAllLineDim("Dimension Set ID",OldDimSetID);
        END;
    end;
}
