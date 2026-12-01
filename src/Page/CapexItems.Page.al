page 50069 "Capex Items"
{
    SourceTable = "Document Approval Delegation";
    SourceTableView = where(Field108 = const(Yes));
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Service Code"; "Service Code")
                {
                }
                field("Service Name"; "Service Name")
                {
                }
                field("G/L Account"; "G/L Account")
                {
                }
                field("G/L Account Name"; "G/L Account Name")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000007; Notes)
            {
            }
            systempart(Control1000000008; MyNotes)
            {
            }
            systempart(Control1000000009; Links)
            {
            }
        }
    }

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Capex:=TRUE;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Capex:=TRUE;
    end;
}
