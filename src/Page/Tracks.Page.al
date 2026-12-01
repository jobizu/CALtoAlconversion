page 56082 Tracks
{
    InsertAllowed = true;
    ModifyAllowed = false;
    SourceTable = Tracks;
    PageType = List;
    CardPageId = "Tracks Card";

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Copyright No"; "Copyright No")
                {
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
                field("Track Language"; "Track Language")
                {
                }
                field("<Track Work Abstract>"; ObjText)
                {
                    Caption = 'Track Work Abstract';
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
