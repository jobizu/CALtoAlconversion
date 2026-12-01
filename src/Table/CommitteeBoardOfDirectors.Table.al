table 69104 "Committee Board Of Directors"
{

    fields
    {
        field(1; Committee; Code[20])
        {
            NotBlank = true;
        }
        field(2; Code; Code[20])
        {
            TableRelation = "Board Of Directors".Code;
            NotBlank = true;

            trigger OnValidate()
            begin
                IF Board.GET(Code) THEN BEGIN
                SurName:=Board.Surname;
                OtherNames:=Board."Other Names";
                END;
            end;
        }
        field(3; SurName; Text[150])
        {
        }
        field(4; OtherNames; Text[150])
        {
        }
        field(5; Designation; Text[100])
        {
        }
        field(6; Remarks; Text[200])
        {
        }
        field(7; Role; Option)
        {
            OptionCaption = ' ,Chairmain,Secretary,Member';
            OptionMembers = " ",Chairmain,Secretary,Member;
        }
        field(8; "Employee No"; Code[20])
        {
            TableRelation = Employee;
        }
        field(9; "Director No"; Code[20])
        {
            TableRelation = Vendor."No." where("Vendor Type" = filter(Director));
        }
    }
    keys
    {
        key(Key1; Committee, Code)
        {
            Clustered = true;
        }
    }

    var
        Board: Record "Board Of Directors";
}
