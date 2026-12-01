table 70142 "IFS Tender Committee Member"
{

    fields
    {
        field(1; "Document No."; Code[20])
        {
            TableRelation = "IFS Tender Committee"."Document No.";
            DataClassification = ToBeClassified;
        }
        field(2; "Committee Type"; Code[20])
        {
            TableRelation = "Procurement Committee Types"."Committee Type";
            DataClassification = ToBeClassified;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(4; Role; Option)
        {
            DataClassification = ToBeClassified;
            OptionCaption = 'Member,Chairperson,Secretary,Consultant';
            OptionMembers = Member,Chairperson,Secretary,Consultant;
        }
        field(5; "Member No."; Code[50])
        {
            TableRelation = Resource."No.";
            DataClassification = ToBeClassified;
            Description = 'Linked to Resource Table (This shall support definition of both staff and non-staff (e.g. Experts and Consultants) who form the committee';

            trigger OnValidate()
            begin


                Resources.GET;
                Resources.SETRANGE("No.","Member No.");
                IF Resources.FINDSET THEN BEGIN
                  "Member Name":=Resources.Name;
                  Emp.RESET;
                  Emp.SETRANGE("No.","Member No.");
                  IF Emp.FINDSET THEN BEGIN
                    "Staff  No.":=Emp."No.";
                    END;

                  END;
            end;
        }
        field(6; "Member Name"; Text[60])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(7; Designation; Text[60])
        {
            DataClassification = ToBeClassified;
            Editable = false;
        }
        field(8; "ID/Passport No"; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(9; "Tax Registration (PIN) No."; Code[30])
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Member Email"; Text[80])
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Telephone No."; Text[50])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Staff  No."; Code[20])
        {
            TableRelation = Employee;
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                Emp.RESET;
                  Emp.SETRANGE("No.","Staff  No.");
                  IF Emp.FINDSET THEN BEGIN
                    Emp.CALCFIELDS("Job Title");
                    Designation:=Emp."Job Title";
                    "ID/Passport No":=Emp."ID Number";
                    "Tax Registration (PIN) No.":=Emp."P.I.N";
                    "Member Email":=Emp."E-Mail";
                    END;
            end;
        }
        field(13; "IFS Code"; Code[20])
        {
            TableRelation = "Standard Purchase Code".Code;
            DataClassification = ToBeClassified;
        }
        field(14; "Notified on Email"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Date/Time Notified"; DateTime)
        {
            DataClassification = ToBeClassified;
        }
        field(16; Destination; Code[100])
        {
            TableRelation = "Work Type" where(Category = filter("Project Team"));
            DataClassification = ToBeClassified;
        }
        field(17; "No. of Days"; Integer)
        {
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin

                IfsCommitte.RESET;
                IfsCommitte.SETRANGE("Document No.","Document No.");
                IF IfsCommitte.FINDSET THEN BEGIN
                  IF IfsCommitte."Primary Region"<>'' THEN BEGIN
                  IF Destination<>IfsCommitte."Primary Region" THEN
                    ERROR(TXT002,IfsCommitte."Primary Region");
                  END;
                  END;
                  HumanResourcesSetup.GET;
                    IF ResourceRec.GET("Member No.") THEN BEGIN
                    ResourceRec.RESET;
                    ResourceRec.SETRANGE("No.","Member No.");
                    IF ResourceRec.FINDSET THEN BEGIN
                        ResourceCost.SETRANGE(Code,ResourceRec."Resource Group No.");
                        ResourceCost.SETRANGE("Work Type Code",Destination);
                            IF ResourceCost.FINDSET THEN BEGIN
                            "Unit Amount":=ResourceCost."Direct Unit Cost";

                            END;


                          "Total Amount":="Unit Amount"*"No. of Days";
                    END;


                 END;
                 //END

            end;
        }
        field(18; "Total Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(19; Type; Code[100])
        {
            TableRelation = "Receipts and Payment Types1" where(Type = filter(Imprest));
            DataClassification = ToBeClassified;

            trigger OnValidate()
            begin
                /*IF AdvanceTypes.GET(Type) THEN
                  "G/l Account":=AdvanceTypes."G/L Account";*/
            end;
        }
        field(20; "Unit Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Committee Type", "Line No")
        {
            Clustered = true;
        }
    }

    var
        ProcurementSetup: Record "Procurement Setup";
        NoMgt: Codeunit "No. Series";
        Resources: Record Resource;
        Emp: Record Employee;
        HRemp: Record Employee;
        ResourceRec: Record Resource;
        ResourceCost: Record "Resource Cost";
        AdvanceTypes: Record "Receipts and Payment Types1";
        WorkType: Record "Work Type";
        IfsCommitteMembers: Record "IFS Tender Committee Member";
        IfsCommitte: Record "IFS Tender Committee";
        TXT001: Label 'The training course %1,is only allowed for the job group %2';
        TXT002: Label 'The destination selected is not in the training region selected,Kindly select %1';
        HumanResourcesSetup: Record "Human Resources Setup";
        ProcCommType: Record "Procurement Committee Types";
        NoOfMembers: Integer;
}
