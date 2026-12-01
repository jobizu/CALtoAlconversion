table 70033 "Files Path Management"
{

    fields
    {
        field(1; No; Code[20])
        {
        }
        field(2; "Line No"; Integer)
        {
        }
        field(3; Path; Text[250])
        {
        }
    }
    keys
    {
        key(Key1; No, "Line No")
        {
            Clustered = true;
        }
    }

    var
        rfprec: Record "Procurement Request";

    trigger OnInsert()
    begin
        rfprec.RESET;
        rfprec.SETFILTER(rfprec.No,No);
        rfprec.SETFILTER(rfprec.Status,'<>%1',rfprec.Status::Open);
        IF rfprec.FINDSET THEN BEGIN
           ERROR('You can Only Add to Open Entries!!');
        END;
    end;

    trigger OnModify()
    begin
        rfprec.RESET;
        rfprec.SETFILTER(rfprec.No,No);
        rfprec.SETFILTER(rfprec.Status,'<>%1',rfprec.Status::Open);
        IF rfprec.FINDSET THEN BEGIN
           ERROR('You can Only Modify Open Entries!!');
        END;
    end;

    trigger OnDelete()
    begin
        rfprec.RESET;
        rfprec.SETFILTER(rfprec.No,No);
        rfprec.SETFILTER(rfprec.Status,'<>%1',rfprec.Status::Open);
        IF rfprec.FINDSET THEN BEGIN
           ERROR('You can Only Delete Open Entries!!');
        END;
    end;
}
