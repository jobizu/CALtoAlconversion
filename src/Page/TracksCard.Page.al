page 56083 "Tracks Card"
{
    SourceTable = Tracks;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Copyright No"; "Copyright No")
                {
                    Editable = true;
                }
                field("Copyright Title"; "Copyright Title")
                {
                }
                field("Track Title"; "Track Title")
                {
                }
                field("Track Work Category"; "Track Work Category")
                {
                }
                field("Track Work SubCategory"; "Track Work SubCategory")
                {
                }
                field("Track Category Description"; "Track Category Description")
                {
                }
                field("Track SubCategory Desc"; "Track SubCategory Desc")
                {
                }
                field("Date of Fixation/Reduction"; "Date of Fixation/Reduction")
                {
                }
                field("Track Works Abstract"; ObjText)
                {
                    MultiLine = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS("Track Work Abstract");
                        "Track Work Abstract".CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR("Track Work Abstract");
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         "Track Work Abstract".CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);

                        END;
                    end;
                }
                field("Track Language"; "Track Language")
                {
                }
            }
            group("Production Details")
            {
                field("Prod/Pub Name"; "Prod/Pub Name")
                {
                }
                field("Prod/Pub ID No/Company Reg No"; "Prod/Pub ID No/Company Reg No")
                {
                }
                field("Prod/Pub P.I.N"; "Prod/Pub P.I.N")
                {
                }
                field("Assignment/License Date"; "Assignment/License Date")
                {
                }
                field("1st Country of Production"; "1st Country of Production")
                {
                }
                field("Production Category"; "Production Category")
                {
                }
                field("Prod/Pub Phone No."; "Prod/Pub Phone No.")
                {
                }
                field("Prod/Pub Email"; "Prod/Pub Email")
                {
                }
                field("Producer Address"; "Producer Address")
                {
                }
                field("Producer Post Code"; "Producer Post Code")
                {
                }
            }
            group(Control25)
            {
                Caption = 'Other Persons';
                part(Control24; "Tracks Other Persons")
                {
                    SubPageLink = Copyright = field("Copyright No"), "Tracks No" = field("Line No");
                }
            }
        }
    }

    var
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;

    trigger OnAfterGetRecord()
    begin
        CALCFIELDS("Track Work Abstract");
        "Track Work Abstract".CREATEINSTREAM(ObjInstr);
        Obj.READ(ObjInstr);
        ObjText:=FORMAT(Obj);
    end;
}
