page 69080 "Documents E-mailed Log1"
{
    Editable = false;
    SourceTable = "Document E-mail Log";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Entry No"; "Entry No")
                {
                }
                field("S/no"; "S/no")
                {
                }
                field("Customer No"; "Customer No")
                {
                }
                field("Customer Name"; "Customer Name")
                {
                }
                field("E-mailed To"; "E-mailed To")
                {
                }
                field(Date; Date)
                {
                }
                field("Document Type"; "Document Type")
                {
                }
                field("File Extension"; "File Extension")
                {
                }
                field(Time; Time)
                {
                }
                field("Profit Centre"; "Profit Centre")
                {
                }
                field("Branch code"; "Branch code")
                {
                }
                field("Sender ID"; "Sender ID")
                {
                }
            }
        }
    }

    trigger OnInit()
    begin
        //
    end;
}
