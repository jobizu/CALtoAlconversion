table 56062 "ICT Issuance Voucher Lines"
{

    fields
    {
        field(1; "No."; Code[10])
        {
            TableRelation = "ICT Issuance Voucher"."No.";
            DataClassification = ToBeClassified;
        }
        field(2; Code; Code[10])
        {
            TableRelation = if (Type = const(Movement)) "ICT Inventory".Code else if (Type = const(Issuance), "Leasing/Issuing" = const(Issuing)) "ICT Inventory".Code where(Status = filter(<> Issued), "Leasing/Issuing" = filter(Issuing)) else if (Type = const(Issuance), "Leasing/Issuing" = const(Leasing)) "ICT Inventory".Code where(Status = filter(<> Leased), Status = filter(<> Issued), "Leasing/Issuing" = filter(Leasing));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ICTInventory.RESET;
                ICTInventory.SETRANGE(Code,Code);
                IF ICTInventory.FINDSET THEN BEGIN
                  Description:=ICTInventory.Description;
                  "Serial No.":=ICTInventory."Serial No.";
                  "FA No":=ICTInventory."Sub Type No.";
                  "Current Assigned Employee":=ICTInventory."Current Assigned Employee";
                   "Dpt Current Assigned":=ICTInventory."Current Assigned Division/Unit";

                  END;
            end;
        }
        field(3; Description; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Serial No."; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Duration of Use start date"; Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                //MESSAGE('Staing');
                ICTIssuanceEntries.RESET;
                ICTIssuanceEntries.SETRANGE(ICTIssuanceEntries.Code,Code);
                //ICTIssuanceEntries.SETFILTER("Duration of Use start date",'= %1..%2',ICTIssuanceEntries."Duration of Use start date",ICTIssuanceEntries."Duration of Use end date");
                IF ICTIssuanceEntries.FINDSET THEN BEGIN
                  IF ("Duration of Use start date" <= ICTIssuanceEntries."Duration of Use end date")AND("Duration of Use start date" >= ICTIssuanceEntries."Duration of Use start date") THEN BEGIN
                  ERROR('Error!! There exist a reservation for the item on this date');
                    END;
                  END;
            end;
        }
        field(6; "Duration of Use end date"; Date)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                ICTIssuanceEntries.RESET;
                ICTIssuanceEntries.SETRANGE(ICTIssuanceEntries.Code,Code);
                //ICTIssuanceEntries.SETFILTER("Duration of Use end date",'= %1..%2',ICTIssuanceEntries."Duration of Use start date",ICTIssuanceEntries."Duration of Use end date");
                IF ICTIssuanceEntries.FINDSET THEN BEGIN
                   IF ("Duration of Use end date" <= ICTIssuanceEntries."Duration of Use end date")AND("Duration of Use end date" >= ICTIssuanceEntries."Duration of Use start date") THEN BEGIN
                  ERROR('Error!! There exist a reservation for the item on this date');
                    END;
                  END;
                //startday:=DT2DATE("Duration of Use start date");
                //endday:=DT2DATE("Duration of Use end date");
                //"Duration of Use":="Duration of Use end date"-"Duration of Use start date";
            end;
        }
        field(7; "Duration of Use"; DateFormula)
        {
            Enabled = false;
            DataClassification = ToBeClassified;
        }
        field(8; "FA No"; Code[10])
        {
            TableRelation = "Fixed Asset"."No.";
            DataClassification = ToBeClassified;
        }
        field(9; "Reason For Movement"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(10; Type; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Issuance,Movement';
            OptionMembers = Issuance,Movement;
        }
        field(11; "Dpt Current Assigned"; Code[10])
        {
            TableRelation = Employee."No.";
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Employee.SETRANGE("No.","Dpt Current Assigned");
                IF Employee.FINDSET THEN BEGIN
                  "Current Assigned Employee":=Employee."First Name"+' '+Employee."Last Name";
                  END;
            end;
        }
        field(12; "Current Assigned Employee"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; Comment; Text[400])
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Leasing/Issuing"; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Leasing, Issuing';
            OptionMembers = Leasing,Issuing;
        }
        field(15; Select; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(16; Posted; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "No.", Type, Code)
        {
            Clustered = true;
        }
    }

    var
        ICTInventory: Record "ICT Inventory";
        Employee: Record Employee;
        ICTIssuanceEntries: Record "ICT Issuance Entries";
        startday: Integer;
        endday: Date;
}
