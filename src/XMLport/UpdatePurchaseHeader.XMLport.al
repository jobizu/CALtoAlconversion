xmlport 50008 "Update Purchase Header"
{
    TransactionType = Update;
    Format = VariableText;

    schema
    {
        textelement(Root)
        {
            tableelement("Purchase Header"; "Purchase Header")
            {
                XmlName = 'PurchaseHeader';
                AutoSave = false;
                AutoUpdate = true;
                fieldelement(No; "Purchase Header"."No.")
                {
                }
                fieldelement(DocType; "Purchase Header"."Document Type")
                {
                }
                fieldelement(Department; "Purchase Header"."Shortcut Dimension 1 Code")
                {
                }

                trigger OnAfterInsertRecord()
                begin
                    //"Purchase Header".VALIDATE("Purchase Header"."Shortcut Dimension 1 Code","Purchase Header"."Location Code");
                end;

                trigger OnAfterModifyRecord()
                begin
                    "Purchase Header".VALIDATE("Purchase Header"."Shortcut Dimension 1 Code","Purchase Header"."Location Code");
                end;
            }
        }
    }
}
