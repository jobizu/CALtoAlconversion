page 70103 "Asset Disposal Card"
{
    SourceTable = "Asset Disposal";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("Disposal No"; "Disposal No")
                {
                }
                field(Description; Description)
                {
                }
                field("Item/Fixed Asset"; "Item/Fixed Asset")
                {
                }
                field("Asset Code"; "Asset Code")
                {
                }
                field("Asset Name"; "Asset Name")
                {
                }
                field("Committee Code"; "Committee Code")
                {
                }
                field("Committee Recommendations"; "Committee Recommendations")
                {
                }
                field("Valuation Amount"; "Valuation Amount")
                {
                }
                field(Status; Status)
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group("<Action1000000024>")
            {
                Caption = 'Disposal Committee Minutes';
                Visible = true;
                action("<Action1000000025>")
                {
                    ShortcutKey = 'Return';
                    Caption = 'Open';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF InteractTemplLanguage.GET("Disposal No","Language Code (Default)") THEN
                          InteractTemplLanguage.OpenAttachment;
                    end;
                }
                action("<Action1000000026>")
                {
                    Ellipsis = true;
                    Caption = 'Create';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF NOT InteractTemplLanguage.GET("Disposal No","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.INIT;
                          InteractTemplLanguage."Interaction Template Code" := "Disposal No";
                          InteractTemplLanguage."Language Code" := "Language Code (Default)";
                          InteractTemplLanguage.Description := Description;
                        END;
                        InteractTemplLanguage.CreateAttachment;
                        CurrPage.UPDATE;
                        Attachement:=Attachement::Yes;
                        MODIFY;
                    end;
                }
                action("<Action1000000027>")
                {
                    Ellipsis = true;
                    Caption = 'Copy &from';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF NOT InteractTemplLanguage.GET("Disposal No","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.INIT;
                          InteractTemplLanguage."Interaction Template Code" :="Disposal No";
                          InteractTemplLanguage."Language Code" := "Language Code (Default)";
                          InteractTemplLanguage.Description := Description;
                          InteractTemplLanguage.INSERT;
                          COMMIT;
                        END;
                        InteractTemplLanguage.CopyFromAttachment;
                        CurrPage.UPDATE;
                        Attachement:=Attachement::Yes;
                        MODIFY;
                    end;
                }
                action("<Action1000000028>")
                {
                    Ellipsis = true;
                    Caption = 'Import';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF NOT InteractTemplLanguage.GET("Disposal No","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.INIT;
                          InteractTemplLanguage."Interaction Template Code" := "Disposal No";
                          InteractTemplLanguage."Language Code" := "Language Code (Default)";
                          InteractTemplLanguage.Description := Description;
                          InteractTemplLanguage.INSERT;
                        END;
                        InteractTemplLanguage.ImportAttachment;
                        CurrPage.UPDATE;
                        Attachement:=Attachement::Yes;
                        MODIFY;
                    end;
                }
                action("<Action1000000029>")
                {
                    Ellipsis = true;
                    Caption = 'E&xport';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF InteractTemplLanguage.GET("Disposal No","Language Code (Default)") THEN
                          InteractTemplLanguage.ExportAttachment;
                    end;
                }
                action("<Action1000000030>")
                {
                    Ellipsis = true;
                    Caption = 'Remove';

                    trigger OnAction()
                    var
                        InteractTemplLanguage: Record "Interaction Tmpl. Language";
                    begin
                        IF InteractTemplLanguage.GET("Disposal No","Language Code (Default)") THEN BEGIN
                          InteractTemplLanguage.RemoveAttachment(TRUE);
                          Attachement:=Attachement::No;
                          MODIFY;
                        END;
                    end;
                }
            }
        }
        area(Processing)
        {
            action("<Action1000000041>")
            {
                Caption = 'Send Approval Request';

                trigger OnAction()
                var
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin
                    //IF ApprovalMgt.SendDisposalApprovalRequest(Rec) THEN;
                end;
            }
            action("<Action1000000042>")
            {
                Caption = 'Cancel Approval Request';

                trigger OnAction()
                var
                    ApprovalMgt: Codeunit "Approvals Mgmt.";
                begin
                    //IF ApprovalMgt.CancelDisposalApprovalRequest(Rec,TRUE,TRUE) THEN;
                end;
            }
        }
    }
}
