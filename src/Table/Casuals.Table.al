table 57011 Casuals
{

    fields
    {
        field(1; "Imprest Memo No."; Code[20])
        {
            TableRelation = "Imprest Memo";
        }
        field(2; Type; Option)
        {
            OptionCaption = 'Skilled,Unskilled';
            OptionMembers = Skilled,Unskilled;
        }
        field(3; "No. Required"; Integer)
        {

            trigger OnValidate()
            begin
                //VALIDATE("Work Type");
            end;
        }
        field(4; "Work Type"; Code[50])
        {
            TableRelation = "Work Type" where(Category = filter(Labour));

            trigger OnValidate()
            begin
                //Ushindi
                CALCFIELDS(Project);
                //Ushindi
                IF "Work Type"<>'' THEN
                  BEGIN
                    IF ResourceRec.GET("Resource No.") THEN;
                    IF ResourceRec."Resource Group No."<>'' THEN
                      BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::Resource,"Resource No.","Work Type") THEN
                          BEGIN
                            Amount:=ResourceCost."Direct Unit Cost"*"No. of Days"*"No. Required";
                            Rate:=ResourceCost."Direct Unit Cost";
                          END
                        ELSE
                        IF ResourceCost.GET(ResourceCost.Type::"Group(Resource)",ResourceRec."Resource Group No.","Work Type") THEN
                          BEGIN
                           Rate:=ResourceCost."Direct Unit Cost";
                           Amount:=ResourceCost."Direct Unit Cost"*"No. of Days"*"No. Required";
                          END
                      END ELSE
                      BEGIN
                       IF ResourceCost.GET(ResourceCost.Type::Resource,"Resource No.","Work Type") THEN
                         BEGIN
                          Rate:=ResourceCost."Direct Unit Cost";
                          Amount:=ResourceCost."Direct Unit Cost"*"No. of Days"*"No. Required";
                         END
                       ELSE BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::All,'',"Work Type") THEN
                          BEGIN
                           Rate:=ResourceCost."Direct Unit Cost";
                           Amount:=ResourceCost."Direct Unit Cost"*"No. of Days"*"No. Required";
                          END
                        ELSE
                          ERROR(Text000);
                       END;
                      END;
                  END ELSE
                  ERROR(Text001);

                WTRec.RESET;
                WTRec.SETRANGE(Code,"Work Type");
                IF WTRec.FIND('-') THEN BEGIN
                   "G/L Account":=WTRec."G/L Account";
                  END;
            end;
        }
        field(5; "No. of Days"; Decimal)
        {

            trigger OnValidate()
            begin
                //VALIDATE("Work Type");
                Amount:="No. Required"*"No. of Days"*Rate;
            end;
        }
        field(6; Rate; Decimal)
        {
            Editable = false;
        }
        field(7; Amount; Decimal)
        {
            Editable = false;
        }
        field(8; Activity; Text[250])
        {
        }
        field(9; "Resource No."; Code[20])
        {
            TableRelation = if (Type = const(Skilled)) Resource where(Type = const(Person));
        }
        field(10; Posted; Boolean)
        {
        }
        field(11; Linked; Boolean)
        {
        }
        field(24; Project; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Memo".Project where("No." = field("Imprest Memo No.")));
        }
        field(25; "Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting), "Job No." = field(Project));

            trigger OnValidate()
            begin
                CALCFIELDS(Project);

                IF TaskRec.GET(Project,"Task No.") THEN;
                "Job Task Description":=TaskRec.Description;
            end;
        }
        field(26; "Actual No. of Days"; Decimal)
        {

            trigger OnValidate()
            begin
                VALIDATE("Work Type");
            end;
        }
        field(27; Surrendered; Boolean)
        {
        }
        field(57000; "Job Task Description"; Text[50])
        {
            Caption = 'Job Task Description';
            Editable = false;
        }
        field(57001; "Actual Rate"; Decimal)
        {
        }
        field(57002; "Actual Amount"; Decimal)
        {
        }
        field(57003; "G/L Account"; Code[30])
        {
            TableRelation = "G/L Account";
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Imprest Memo No.", Type, "Resource No.")
        {
            Clustered = true;
        }
    }

    var
        WTRec: Record "Work Type";
        ResourceRec: Record Resource;
        ResourceCost: Record "Resource Cost";
        Text000: Label 'Kindly setup resource costs';
        Text001: Label 'Kindly insert the work type';
        TaskRec: Record "Job Task";
}
