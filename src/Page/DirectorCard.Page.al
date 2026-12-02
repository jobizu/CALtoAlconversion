page 69089 "Director Card"
{
    Caption = 'Board Members Card';
    DeleteAllowed = false;
    SourceTable = Vendor;
    SourceTableView = where("Vendor Type" = const(Director));
    PageType = Card;
    RefreshOnActivate = true;
    PromotedActionCategories = 'New,Process,Report,Approve,Request Approval';

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                field("No."; "No.")
                {
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Name; Name)
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field(Address; Address)
                {
                }
                field("Address 2"; "Address 2")
                {
                }
                field("Post Code"; "Post Code")
                {
                    Importance = Promoted;
                }
                field("Country/Region Code"; "Country/Region Code")
                {
                }
                field("Phone No."; "Phone No.")
                {
                }
                field(Contact; Contact)
                {
                    Importance = Promoted;
                    Editable = ContactEditable;

                    trigger OnValidate()
                    begin
                        ContactOnAfterValidate;
                    end;
                }
                field(City; City)
                {
                }
                field("Status 1"; "Status 1")
                {
                }
                field("Appointment Date"; "Appointment Date")
                {
                }
                field("Termination Date"; "Termination Date")
                {
                }
                field("Search Name"; "Search Name")
                {
                }
                field(Blocked; Blocked)
                {
                }
                field("Last Date Modified"; "Last Date Modified")
                {
                }
            }
            group(Control1902768601)
            {
                Caption = 'Communication';
                field("Phone No.2"; "Phone No.")
                {
                    Importance = Promoted;
                }
                field("Fax No."; "Fax No.")
                {
                }
                field("E-Mail"; "E-Mail")
                {
                    Importance = Promoted;
                }
                field("Home Page"; "Home Page")
                {
                }
                field("IC Partner Code"; "IC Partner Code")
                {
                }
            }
            group(Control1000000006)
            {
                Caption = 'Payment Information';
                field("Bank Account Number"; Tel)
                {
                }
                field("Bank Code"; "Bank Account Number")
                {
                }
                field("Bank Name"; "Bank Branch")
                {
                }
                field("Branch Code"; Email)
                {
                }
                field("Branch Name"; "Vendor's Bank")
                {
                }
                field("Total Allowances"; "Total Allowances")
                {
                }
                field("Total Deductions"; "Total Deductions")
                {
                }
                field("PIN Number"; "PIN Number")
                {
                }
                field("Cumm. PAYE"; "Cumm. PAYE")
                {
                }
                field("Taxable Income"; "Taxable Income")
                {
                }
                field("Payroll Pay Mode"; "Payroll Pay Mode")
                {
                }
                field("Pay Mode Filter"; "Pay Mode Filter")
                {
                }
                field("Pays tax"; "Pays tax")
                {
                }
                field("Non Cash Benefit"; "Non Cash Benefit")
                {
                    Enabled = false;
                    Editable = false;
                }
            }
            group(Control1905885101)
            {
                Caption = 'Invoicing';
                field("Pay-to Vendor No."; "Pay-to Vendor No.")
                {
                }
                field("VAT Registration No."; "VAT Registration No.")
                {

                    trigger OnDrillDown()
                    var
                        VATRegistrationLogMgt: Codeunit "VAT Registration Log Mgt.";
                    begin
                        VATRegistrationLogMgt.AssistEditVendorVATReg(Rec);
                    end;
                }
                field(GLN; GLN)
                {
                }
                field("Gen. Bus. Posting Group"; "Gen. Bus. Posting Group")
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("VAT Bus. Posting Group"; "VAT Bus. Posting Group")
                {
                    ShowMandatory = true;
                }
                field("Vendor Posting Group"; "Vendor Posting Group")
                {
                    Importance = Promoted;
                    ShowMandatory = true;
                }
                field("Invoice Disc. Code"; "Invoice Disc. Code")
                {
                    NotBlank = true;
                }
                field("Prices Including VAT"; "Prices Including VAT")
                {
                }
                field("Prepayment %"; "Prepayment %")
                {
                }
            }
            group(Control1901677601)
            {
                Caption = 'Payments';
                field("Application Method"; "Application Method")
                {
                }
                field("Partner Type"; "Partner Type")
                {
                }
                field("Payment Terms Code"; "Payment Terms Code")
                {
                    Importance = Promoted;
                }
                field("Payment Method Code"; "Payment Method Code")
                {
                    Importance = Promoted;
                }
                field(Priority; Priority)
                {
                }
                field("Cash Flow Payment Terms Code"; "Cash Flow Payment Terms Code")
                {
                }
                field("Our Account No."; "Our Account No.")
                {
                }
                field("Block Payment Tolerance"; "Block Payment Tolerance")
                {

                    trigger OnValidate()
                    begin
                        IF "Block Payment Tolerance" THEN BEGIN
                          IF CONFIRM(Text002,FALSE) THEN
                            PaymentToleranceMgt.DelTolVendLedgEntry(Rec);
                        END ELSE BEGIN
                          IF CONFIRM(Text001,FALSE) THEN
                            PaymentToleranceMgt.CalcTolVendLedgEntry(Rec);
                        END;
                    end;
                }
                field("Creditor No."; "Creditor No.")
                {
                }
            }
            group(Control1901075901)
            {
                Caption = 'Receiving';
                field("Location Code"; "Location Code")
                {
                    Importance = Promoted;
                }
                field("Shipment Method Code"; "Shipment Method Code")
                {
                    Importance = Promoted;
                }
                field("Lead Time Calculation"; "Lead Time Calculation")
                {
                    Importance = Promoted;
                }
                field("Base Calendar Code"; "Base Calendar Code")
                {
                    DrillDown = false;
                }
                // BC29: 'Codeunit Microsoft.Foundation.Calendar."Calendar Management"' does not contain a definition for 'CustomizedCalendarExistText'
                // field("Customized Calendar"; CalendarMgmt.CustomizedCalendarExistText(CustomizedCalendar."Source Type"::Vendor,"No.",'',"Base Calendar Code"))
                // {
                    // Caption = 'Customized Calendar';
                    // Editable = false;

                    // trigger OnDrillDown()
                    // begin
                        // CurrPage.SAVERECORD;
                        // TESTFIELD("Base Calendar Code");
                        // CalendarMgmt.ShowCustomizedCalendar(CustomizedCalEntry."Source Type"::Vendor,"No.",'',"Base Calendar Code");
                    // end;
                // }
            }
            group(Control1907468901)
            {
                Caption = 'Foreign Trade';
                field("Currency Code"; "Currency Code")
                {
                    Importance = Promoted;
                }
                field("Language Code"; "Language Code")
                {
                }
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action1000000022)
            {
                Caption = 'E&mployee';
                Image = Employee;
                action(Action1000000021)
                {
                    RunObject = page "Human Resource Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(Employee), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Action1000000020)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "Table ID" = const(5200), "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action1000000019)
                {
                    RunObject = page "Employee Picture";
                    Caption = '&Picture';
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action1000000018)
                {
                    RunObject = page "Alternative Address List";
                    Caption = '&Alternative Addresses';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Addresses;
                }
                action(Action1000000017)
                {
                    RunObject = page "Employee Relatives";
                    Caption = '&Relatives';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Relatives;
                }
                action(Action1000000016)
                {
                    RunObject = page "Misc. Article Information";
                    Caption = 'Mi&sc. Article Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Filed;
                }
                action(Action1000000015)
                {
                    RunObject = page "Confidential Information";
                    Caption = '&Confidential Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Lock;
                }
                action(Action1000000014)
                {
                    RunObject = page "Employee Qualifications";
                    Caption = 'Q&ualifications';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Certificate;
                }
                action(Action1000000013)
                {
                    RunObject = page "Employee Absences";
                    Caption = 'A&bsences';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Absence;
                }
                separator(Action1000000012)
                {
                }
                action(Action1000000011)
                {
                    RunObject = page "Empl. Absences by Categories";
                    Caption = 'Absences by Ca&tegories';
                    RunPageLink = "No." = field("No."), "Employee No. Filter" = field("No.");
                    Image = AbsenceCategory;
                }
                action(Action1000000010)
                {
                    RunObject = page "Misc. Articles Overview";
                    Caption = 'Misc. Articles &Overview';
                    Image = FiledOverview;
                }
                action(Action1000000009)
                {
                    RunObject = page "Confidential Info. Overview";
                    Caption = 'Co&nfidential Info. Overview';
                    Image = ConfidentialOverview;
                }
                separator(Action1000000008)
                {
                }
                action(Action1000000007)
                {
                    Caption = 'Online Map';
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
            }
            group(Action71)
            {
                Caption = '&Purchases';
                Image = Purchasing;
            }
            action(Action1000000028)
            {
                Ellipsis = true;
                Caption = 'Assign Default Earn/Ded';
                Promoted = true;
                PromotedIsBig = true;
                Image = Default;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                end;
            }
            action(Action1000000027)
            {
                RunObject = page "Director Ledger Entries";
                Ellipsis = true;
                Caption = 'Assign Earnings';
                RunPageLink = "Director No" = field("No."), Type = const(Payment), Closed = const(false);
                Promoted = true;
                PromotedIsBig = true;
                Image = Payment;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                end;
            }
            action(Action1000000026)
            {
                RunObject = page "Director Ledger Entries";
                Ellipsis = true;
                Caption = 'Assign Deductions';
                RunPageLink = "Director No" = field("No."), Type = const(Deduction), Closed = const(false);
                Promoted = true;
                PromotedIsBig = true;
                Image = Cost;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    //IM.GenerateAcquisitionJournal(Rec);
                end;
            }
            action(Action1000000025)
            {
                Ellipsis = true;
                Caption = '&Generate Payslip';
                Promoted = true;
                PromotedIsBig = true;
                Image = Report;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    // //IM.GenerateAcquisitionJournal(Rec);
                    //
                    Payperiod.RESET;
                    Payperiod.SETRANGE(Payperiod.Closed,FALSE);
                      IF Payperiod.FIND('-') THEN
                      CurrentMonth:=Payperiod."Starting Date";
                       DirectorRec.SETRANGE(DirectorRec."No.","No.");
                       DirectorRec.SETRANGE(DirectorRec."Pay Period Filter",CurrentMonth);

                      REPORT.RUN(89033,TRUE,FALSE,DirectorRec);
                end;
            }
            separator(Action1000000024)
            {
            }
            action(Action1000000023)
            {
                Ellipsis = true;
                Caption = '&Run Director Payroll';
                Promoted = true;
                PromotedIsBig = true;
                Image = Calculate;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    StdGenJnl: Record "Standard General Journal";
                begin
                    // //IM.GenerateRedemptionJournal(Rec);
                    //
                    Payperiod.RESET;
                    Payperiod.SETRANGE(Payperiod.Closed,FALSE);
                     IF Payperiod.FIND('-') THEN
                      CurrentMonth:=Payperiod."Starting Date";
                        DirectorRec.SETRANGE("No.","No.");
                        DirectorRec.SETRANGE("Pay Period Filter",CurrentMonth);
                        REPORT.RUN(89032,TRUE,FALSE,DirectorRec);
                end;
            }
        }
    }

    var
        CalendarMgmt: Codeunit "Calendar Management";
        PaymentToleranceMgt: Codeunit "Payment Tolerance Management";
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomizedCalEntry: Record "Customized Calendar Entry";
        CustomizedCalendar: Record "Customized Calendar Change";
        Text001: Label 'Do you want to allow payment tolerance for entries that are currently open?';
        Text002: Label 'Do you want to remove payment tolerance from entries that are currently open?';
        MapPointVisible: Boolean;
        ContactEditable: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        Text003: Label 'Text';
        Payperiod: Record "Directorsl PeriodX";
        DirectorRec: Record Vendor;
        CurrentMonth: Date;

    local procedure ActivateFields()
    begin
        SetSocialListeningFactboxVisibility;
        ContactEditable := "Primary Contact No." = '';
    end;

    local procedure ContactOnAfterValidate()
    begin
        ActivateFields;
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        // BC29: Codeunit 'Social Listening Management' is missing
        // SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        // BC29: Social Listening was removed. SocialListeningMgt.GetVendFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    trigger OnInit()
    begin
        ContactEditable := TRUE;
        MapPointVisible := TRUE;
    end;

    trigger OnOpenPage()
    var
        MapMgt: Codeunit "Online Map Management";
    begin
        ActivateFields;
        IF NOT MapMgt.TestSetup THEN
          MapPointVisible := FALSE;
    end;

    trigger OnAfterGetRecord()
    begin
        ActivateFields;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        "Vendor Type":="Vendor Type"::Director;
    end;

    trigger OnAfterGetCurrRecord()
    begin
        ActivateFields;
        OpenApprovalEntriesExistCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
    end;
}
