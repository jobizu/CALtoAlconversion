table 70040 "RFQ Evaluation Lists"
{

    fields
    {
        field(1; "RFP No."; Code[20])
        {
        }
        field(2; "Evaluation Type"; Option)
        {
            OptionMembers = " ",Mandatory,Technical,Financial;
        }
        field(3; "Line No"; Integer)
        {
            AutoIncrement = true;
        }
        field(4; Description; Text[250])
        {
        }
        field(5; Score; Decimal)
        {
        }
        field(6; "Maximum Score"; Decimal)
        {
        }
    }
    keys
    {
        key(Key1; "RFP No.", "Evaluation Type", "Line No")
        {
            Clustered = true;
        }
    }

    var
        evallist: Record "RFQ Evaluation Lists";
        rfprec: Record "Procurement Request";

    trigger OnInsert()
    begin
        //ERROR('%1..%2..%3',"RFP No.","Evaluation Type","Line No");
        evallist.RESET;
        evallist.SETFILTER(evallist."RFP No.","RFP No.");
        evallist.SETFILTER(evallist."Evaluation Type",'%1',"Evaluation Type");
        IF evallist.FINDLAST THEN BEGIN
           // message('...');
           //"Line No":=evallist."Line No"+1;
        END;
        IF NOT evallist.FINDLAST THEN BEGIN
          // "Line No":=1;
        END;



        rfprec.RESET;
        rfprec.SETFILTER(rfprec.No,"RFP No.");
        rfprec.SETFILTER(rfprec.Status,'<>%1',rfprec.Status::Open);
        IF rfprec.FINDSET THEN BEGIN
           ERROR('You can Only Add to Open Entries!!');
        END;
    end;

    trigger OnModify()
    begin
        rfprec.RESET;
        rfprec.SETFILTER(rfprec.No,"RFP No.");
        rfprec.SETFILTER(rfprec.Status,'<>%1',rfprec.Status::Open);
        IF rfprec.FINDSET THEN BEGIN
           ERROR('You can Only Modify Open Entries!!');
        END;
    end;

    trigger OnDelete()
    begin
        rfprec.RESET;
        rfprec.SETFILTER(rfprec.No,"RFP No.");
        rfprec.SETFILTER(rfprec.Status,'<>%1',rfprec.Status::Open);
        IF rfprec.FINDSET THEN BEGIN
           ERROR('You can Only Delete Open Entries!!');
        END;
    end;
}
