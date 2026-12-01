page 57108 "Staff Claim Lines"
{
    SourceTable = "PV Lines";
    PageType = ListPart;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Type; Type)
                {
                    Visible = false;
                }
                field("Account Type"; "Account Type")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Account No"; "Account No")
                {
                    Visible = false;
                }
                field("Account Name"; "Account Name")
                {
                    Visible = false;
                    Editable = false;
                }
                field("Type of Expense"; "Type of Expense")
                {
                    Caption = 'Vote Item';

                    trigger OnValidate()
                    begin

                        /*IF VoteItem.GET()THEN
                          Description:=VoteItem.Description;*/
                    end;
                }
                field(Description; Description)
                {
                }
                field(Amount; Amount)
                {
                }
            }
        }
    }

    var
        VoteItem: Record "Receipts and Payment Types1";
}
