table 65032 "AdminTeam Members"
{
    Caption = 'AdminTeam Members';

    fields
    {
        field(1; "Team Code"; Code[10])
        {
            TableRelation = "Grant Admin Team".Code;
            Caption = 'Team Code';
            NotBlank = true;
        }
        field(2; "Admin Code"; Code[20])
        {
            TableRelation = Resource."No." where(Admin = const(true));
            Caption = 'Admin Code';
            NotBlank = true;
        }
        field(3; "Team Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Team.Name where(Code = field("Team Code")));
            Caption = 'Team Name';
            Editable = false;
        }
        field(4; "Admin Name"; Text[50])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Resource.Name where("No." = field("Admin Code"), Admin = const(true)));
            Caption = 'Admin Name';
            Editable = false;
        }
    }
    keys
    {
        key(Key1; "Team Code", "Admin Code")
        {
            Clustered = true;
        }
        key(Key2; "Admin Code")
        {
        }
    }
}
