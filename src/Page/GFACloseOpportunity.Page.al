page 65095 "GFA Close Opportunity"
{
    Caption = 'Close Opportunity';
    InsertAllowed = false;
    DeleteAllowed = false;
    LinksAllowed = false;
    SourceTable = "GFA Opportunity Entry";
    DataCaptionExpression = Caption;
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field(OptionWon; "Action Taken")
                {
                    Caption = 'Opportunity Status';
                    ToolTip = 'Specifies the action that was taken when the entry was last updated. There are six options:';
                    ApplicationArea = RelationshipMgmt;
                    ValuesAllowed = Won, Lost;

                    trigger OnValidate()
                    var
                        CloseOpportunityCode: Record "Funding Decision Reasons";
                    begin
                        IF "Action Taken" = "Action Taken"::Lost THEN
                          LostActionTakenOnValidate;
                        IF "Action Taken" = "Action Taken"::Won THEN
                          WonActionTakenOnValidate;

                        CASE "Action Taken" OF
                          "Action Taken"::Won:
                            BEGIN
                              CalcdCurrentValueLCYEnable := TRUE;
                              IF Opp.GET("Opportunity No.") THEN
                                SalesQuoteEnable := Opp."Sales Document No." <> '';
                            END;
                          "Action Taken"::Lost:
                            BEGIN
                              CalcdCurrentValueLCYEnable := FALSE;
                              SalesQuoteEnable := FALSE;
                            END;
                        END;

                        UpdateEstimates;
                        CASE "Action Taken" OF
                          "Action Taken"::Won:
                            BEGIN
                              CloseOpportunityCode.SETRANGE(Type,CloseOpportunityCode.Type::Won);
                              IF CloseOpportunityCode.COUNT = 1 THEN BEGIN
                                CloseOpportunityCode.FINDFIRST;
                                "Close Opportunity Code" := CloseOpportunityCode.Code;
                              END;
                            END;
                          "Action Taken"::Lost:
                            BEGIN
                              CloseOpportunityCode.SETRANGE(Type,CloseOpportunityCode.Type::Lost);
                              IF CloseOpportunityCode.COUNT = 1 THEN BEGIN
                                CloseOpportunityCode.FINDFIRST;
                                "Close Opportunity Code" := CloseOpportunityCode.Code;
                              END;
                            END;
                        END;
                    end;
                }
                field("Close Opportunity Code"; "Close Opportunity Code")
                {
                    Caption = 'Close Opportunity Code';
                    ToolTip = 'Specifies the code for closing the opportunity.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Date of Change"; "Date of Change")
                {
                    Caption = 'Closing Date';
                    ToolTip = 'Specifies the date this opportunity entry was last changed.';
                    ApplicationArea = RelationshipMgmt;
                }
                field("Calcd. Current Value (LCY)"; "Calcd. Current Value (LCY)")
                {
                    Caption = 'Total Amount Awarded(LCY)';
                    ToolTip = 'Specifies the calculated current value of the opportunity entry.';
                    ApplicationArea = RelationshipMgmt;
                    Enabled = CalcdCurrentValueLCYEnable;
                }
                field("Cancel Old To Do"; "Cancel Old To Do")
                {
                    Caption = 'Cancel Old Tasks';
                    ToolTip = 'Specifies a task is to be cancelled from the opportunity.';
                    ApplicationArea = RelationshipMgmt;
                }
                field(Challenges; Challenges)
                {
                }
                field("Lessons Learnt"; "Lessons Learnt")
                {
                    MultiLine = true;
                }
                field("Mitigating Factors"; "Mitigating Factors")
                {
                    MultiLine = true;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Finish)
            {
                Caption = '&Finish';
                ToolTip = 'Finish closing the opportunity.';
                ApplicationArea = RelationshipMgmt;
                Promoted = true;
                Visible = IsOnMobile;
                InFooterBar = true;
                Image = Approve;

                trigger OnAction()
                begin
                    CheckStatus;
                    FinishWizard;
                    CurrPage.CLOSE;
                end;
            }
            action(SalesQuote)
            {
                Caption = '&Sales Quote';
                ToolTip = 'Create a sales quote based on the opportunity.';
                ApplicationArea = Basic, Suite;
                Promoted = true;
                Enabled = SalesQuoteEnable;
                InFooterBar = true;
                Image = Quote;

                trigger OnAction()
                var
                    SalesHeader: Record "Sales Header";
                begin
                    IF Opp.GET("Opportunity No.") THEN BEGIN
                      Opp.ShowQuote;
                      IF SalesHeader.GET(SalesHeader."Document Type"::Quote,Opp."Sales Document No.") THEN BEGIN
                        "Calcd. Current Value (LCY)" := GetSalesDocValue(SalesHeader);
                        CurrPage.UPDATE;
                      END;
                    END;
                end;
            }
        }
    }

    var
        Text000: Label 'untitled';
        Cont: Record Contact;
        Opp: Record Opportunity;
        ClientTypeManagement: Codeunit "Client Type Management";
        CalcdCurrentValueLCYEnable: Boolean;
        SalesQuoteEnable: Boolean;
        OptionWonEnable: Boolean;
        OptionLostEnable: Boolean;
        IsNotAValidSelectionErr: Label '%1 is not a valid selection.';
        IsOnMobile: Boolean;
        Text001: Label 'untitled';

    local procedure Caption(): Text[260]
    var
        CaptionStr: Text[260];
    begin
        IF Cont.GET("Contact Company No.") THEN
          CaptionStr := COPYSTR(Cont."No." + ' ' + Cont.Name,1,MAXSTRLEN(CaptionStr));
        IF Cont.GET("Contact No.") THEN
          CaptionStr := COPYSTR(CaptionStr + ' ' + Cont."No." + ' ' + Cont.Name,1,MAXSTRLEN(CaptionStr));
        IF CaptionStr = '' THEN
          CaptionStr := Text000;

        EXIT(CaptionStr);
    end;

    local procedure UpdateEditable()
    begin
        IF GETFILTER("Action Taken") <> '' THEN BEGIN
          OptionWonEnable := FALSE;
          OptionLostEnable := FALSE;
        END;
    end;

    local procedure WonActionTakenOnValidate()
    begin
        IF NOT OptionWonEnable THEN
          ERROR(IsNotAValidSelectionErr,"Action Taken");
    end;

    local procedure LostActionTakenOnValidate()
    begin
        IF NOT OptionLostEnable THEN
          ERROR(IsNotAValidSelectionErr,"Action Taken");
    end;

    trigger OnInit()
    begin
        OptionLostEnable := TRUE;
        OptionWonEnable := TRUE;
        SalesQuoteEnable := TRUE;
        CalcdCurrentValueLCYEnable := TRUE;
    end;

    trigger OnOpenPage()
    begin
        UpdateEditable;
        "Cancel Old To Do" := TRUE;
        IsOnMobile := ClientTypeManagement.GetCurrentClientType = CLIENTTYPE::Phone;
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    begin
        IF CloseAction IN [ACTION::OK,ACTION::LookupOK] THEN BEGIN
          CheckStatus;
          FinishWizard;
        END;
    end;
}
