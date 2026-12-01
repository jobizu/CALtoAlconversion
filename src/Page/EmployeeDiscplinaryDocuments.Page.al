page 69181 "Employee Discplinary Documents"
{
    SourceTable = Documents;
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Doc No."; "Doc No.")
                {
                    Editable = false;
                }
                field("Document Description"; "Document Description")
                {
                }
                field("Document Link"; "Document Link")
                {
                    Visible = false;
                }
                field("Attachment No."; "Attachment No.")
                {
                }
                field("Language Code (Default)"; "Language Code (Default)")
                {
                    Visible = false;
                }
                field(Attachment; Attachment)
                {
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Action1102755013)
            {
                Caption = 'Open';
                Promoted = true;
                PromotedIsBig = true;
                Image = Open;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    InteractTemplLanguage: Record "Interaction Tmpl. Language";
                begin
                    IF DocLink.GET("Doc No.","Document Description") THEN

                    BEGIN
                    InteractTemplLanguage.RESET;
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Interaction Template Code","Doc No.");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Language Code",DocLink."Language Code (Default)");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage.Description,DocLink."Document Description");
                    IF InteractTemplLanguage.FINDFIRST THEN
                    //IF InteractTemplLanguage.GET(DocLink."Doc No.",DocLink."Language Code (Default)",DocLink."Document Description") THEN
                      InteractTemplLanguage.OpenAttachment;
                    END;
                end;
            }
            action(Action1102755012)
            {
                Ellipsis = true;
                Caption = 'Create';
                Promoted = true;
                Image = Create_Movement;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    InteractTemplLanguage: Record "Interaction Tmpl. Language";
                begin
                    IF DocLink.GET("Doc No.","Document Description") THEN
                    BEGIN
                    InteractTemplLanguage.RESET;
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Interaction Template Code","Doc No.");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Language Code",DocLink."Language Code (Default)");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage.Description,DocLink."Document Description");
                    IF NOT InteractTemplLanguage.FINDFIRST THEN
                    //iF NOT InteractTemplLanguage.GET(DocLink."Doc No.",DocLink."Language Code (Default)",DocLink."Document Description") THEN
                    BEGIN
                      InteractTemplLanguage.INIT;
                      InteractTemplLanguage."Interaction Template Code" := "Doc No.";
                      InteractTemplLanguage."Language Code" := DocLink."Language Code (Default)";
                      InteractTemplLanguage.Description := "Document Description";
                    END;
                    InteractTemplLanguage.CreateAttachment;
                    CurrPage.UPDATE;
                    DocLink.Attachment:=DocLink.Attachment::Yes;
                    DocLink.MODIFY;
                    END;
                end;
            }
            action(Action1102755011)
            {
                Ellipsis = true;
                Caption = 'Copy & From';
                Promoted = true;
                Image = Copy;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    InteractTemplLanguage: Record "Interaction Tmpl. Language";
                begin
                    IF DocLink.GET("Doc No.","Document Description") THEN
                    BEGIN
                    InteractTemplLanguage.RESET;
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Interaction Template Code","Doc No.");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Language Code",DocLink."Language Code (Default)");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage.Description,DocLink."Document Description");
                    IF InteractTemplLanguage.FINDFIRST THEN
                    //IF InteractTemplLanguage.GET(DocLink."Doc No.",DocLink."Language Code (Default)",DocLink."Document Description") THEN

                    InteractTemplLanguage.CopyFromAttachment;
                    CurrPage.UPDATE;
                    DocLink.Attachment:=DocLink.Attachment::Yes;
                    DocLink.MODIFY;
                    END;
                end;
            }
            action(Action1102755010)
            {
                Ellipsis = true;
                Caption = 'Import';
                Promoted = true;
                PromotedIsBig = true;
                Image = Import;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    InteractTemplLanguage: Record "Interaction Tmpl. Language";
                begin
                    IF DocLink.GET("Doc No.","Document Description") THEN
                    BEGIN
                    InteractTemplLanguage.RESET;
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Interaction Template Code","Doc No.");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Language Code",DocLink."Language Code (Default)");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage.Description,DocLink."Document Description");
                    IF NOT InteractTemplLanguage.FINDFIRST THEN
                    //IF NOT InteractTemplLanguage.GET(DocLink."Doc No.",DocLink."Language Code (Default)",DocLink."Document Description") THEN
                    BEGIN
                      InteractTemplLanguage.INIT;
                      InteractTemplLanguage."Interaction Template Code" := "Doc No.";
                      InteractTemplLanguage."Language Code" := DocLink."Language Code (Default)";
                      InteractTemplLanguage.Description := DocLink."Document Description";
                      InteractTemplLanguage.INSERT;
                    END;
                    InteractTemplLanguage.ImportAttachment;
                    CurrPage.UPDATE;
                    DocLink.Attachment:=DocLink.Attachment::Yes;
                    DocLink.MODIFY;
                    END;
                end;
            }
            action(Action1102755008)
            {
                Ellipsis = true;
                Caption = 'E&xport';
                Promoted = true;
                PromotedIsBig = true;
                Image = Export;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    InteractTemplLanguage: Record "Interaction Tmpl. Language";
                begin
                    IF DocLink.GET("Doc No.","Document Description") THEN
                    BEGIN
                    InteractTemplLanguage.RESET;
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Interaction Template Code","Doc No.");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Language Code",DocLink."Language Code (Default)");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage.Description,DocLink."Document Description");
                    IF InteractTemplLanguage.FINDFIRST THEN
                    //iF InteractTemplLanguage.GET(DocLink."Doc No.",DocLink."Language Code (Default)",DocLink."Document Description") THEN
                      InteractTemplLanguage.ExportAttachment;
                    END;
                end;
            }
            action(Action1102755009)
            {
                Ellipsis = true;
                Caption = 'Remove';
                Promoted = true;
                PromotedIsBig = true;
                Image = RemoveContacts;
                PromotedCategory = Category4;

                trigger OnAction()
                var
                    InteractTemplLanguage: Record "Interaction Tmpl. Language";
                begin
                    IF DocLink.GET("Doc No.","Document Description") THEN
                    BEGIN
                    InteractTemplLanguage.RESET;
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Interaction Template Code","Doc No.");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage."Language Code",DocLink."Language Code (Default)");
                    InteractTemplLanguage.SETRANGE(InteractTemplLanguage.Description,DocLink."Document Description");
                    IF InteractTemplLanguage.FINDFIRST THEN BEGIN
                    //IF InteractTemplLanguage.GET(DocLink."Doc No.",DocLink."Language Code (Default)",DocLink."Document Description") THEN BEGIN
                      InteractTemplLanguage.RemoveAttachment(TRUE);
                      DocLink.Attachment:=DocLink.Attachment::No;
                      DocLink.MODIFY;
                    END;
                    END;
                end;
            }
        }
    }

    var
        InteractTemplLanguage: Record "Interaction Tmpl. Language";
        DocLink: Record Documents;

    procedure GetDocument() Document: Text[200]
    begin
        Document:="Document Description";
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        Type:=Type::Discplinary
    end;
}
