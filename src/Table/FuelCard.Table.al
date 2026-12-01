table 59013 "Fuel Card"
{

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; "Receipt No"; Code[20])
        {
        }
        field(3; "Registration No."; Code[20])
        {
            TableRelation = "Fleet Vehicles."."Registration No.";

            trigger OnValidate()
            begin


                Vehicles.RESET;
                Vehicles.SETRANGE(Vehicles."Registration No.","Registration No.");
                IF Vehicles.FIND('-') THEN BEGIN

                Make:=Vehicles.Make;
                Model:=Vehicles.Model;
                "Fuel Card No.":=Vehicles."Fuel Card No";
                "Fuel Card Pin":=Vehicles."Fuel Card Pin";
                "Allocated vehicle Limit":=Vehicles."Vehicle Limit";
                 END;
                //"Total Allocated Limit":=AllocatedAmount."Document No.";
            end;
        }
        field(4; Make; Text[30])
        {
        }
        field(5; Model; Text[30])
        {
        }
        field(6; "Fuel Card No."; Code[20])
        {
        }
        field(7; "Fuel Card Pin"; Code[20])
        {
        }
        field(8; "vehicle Limit"; Decimal)
        {
        }
        field(11; "Total Allocated Limit"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Limit Types"."Upper Limit");

            trigger OnValidate()
            begin
                CALCFIELDS("Total Amount Spend");
                 "Total Balance":="Total Allocated Limit"-Rec."Total Amount Spend";
            end;
        }
        field(12; "Total Balance"; Decimal)
        {
        }
        field(13; "Allocated vehicle Limit"; Decimal)
        {

            trigger OnValidate()
            begin
                CALCFIELDS("Total Amt Spend per Vehicle");
                "Vehicle Balance":="Allocated vehicle Limit"-"Total Amt Spend per Vehicle";
            end;
        }
        field(14; "Vehicle Balance"; Decimal)
        {
        }
        field(16; "No. Series"; Code[20])
        {
        }
        field(17; "Total Amount Spend"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Fuel Card Entries".Amount);
        }
        field(18; "Total Amt Spend per Vehicle"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Fuel Card Entries".Amount where(RegNo = field("Registration No.")));
        }
        field(19; Status; Option)
        {
            OptionMembers = Open,"Pending Approval",Approved,Rejected,Posting;
        }
        field(20; Posted; Boolean)
        {
        }
        field(21; check; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Vehicle Fuel Card Lines".Amount where("No." = field(No)));
        }
        field(22; lowerlimit; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Limit Types"."Lower Limit");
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
        FltMgtSetup: Record "Fleet Management Setup";
        NoSeriesMgt: Codeunit "No. Series";
        Vehicles: Record "Fleet Vehicles.";
        AllocatedAmount: Record "Limit Types";
        LimitType: Record "Limit Types";

    trigger OnInsert()
    begin
        IF No= '' THEN BEGIN
             FltMgtSetup.GET;
             FltMgtSetup.TESTFIELD(FltMgtSetup."Fuel Card No");
             if No = '' then begin
                 "No. Series" := FltMgtSetup."Fuel Card No";
                 if NoSeriesMgt.AreRelated(FltMgtSetup."Fuel Card No", xRec."No. Series") then
                     "No. Series" := xRec."No. Series";
                 No := NoSeriesMgt.GetNextNo("No. Series", 0D);
             end else
                 NoSeriesMgt.TestManual(FltMgtSetup."Fuel Card No");
        END;
    end;
}
