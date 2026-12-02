page 69183 "Inactive Director List"
{
    Editable = false;
    Caption = 'Inactive Board Members';
    DeleteAllowed = false;
    SourceTable = Vendor;
    SourceTableView = where("Vendor Type" = const(Director), "Status 1" = filter(Inactive));
    PageType = List;
    CardPageId = "Vendor Card";

    layout
    {
        area(Content)
        {
            repeater(Control9)
            {
                field("No."; "No.")
                {
                }
                field(Name; Name)
                {
                }
                field("E-Mail"; "E-Mail")
                {
                }
                field("Post Code"; "Post Code")
                {
                    Visible = false;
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
            }
        }
    }

    actions
    {
        area(Processing)
        {
            group(Action1000000023)
            {
                Caption = 'E&mployee';
                Image = Employee;
                action(Action1000000022)
                {
                    RunObject = page "Human Resource Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const(Employee), "No." = field("No.");
                    Image = ViewComments;
                }
                action(Action1000000021)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = 'Dimensions';
                    RunPageLink = "Table ID" = const(5200), "No." = field("No.");
                    Image = Dimensions;
                }
                action(Action1000000020)
                {
                    RunObject = page "Employee Picture";
                    Caption = '&Picture';
                    RunPageLink = "No." = field("No.");
                    Image = Picture;
                }
                action(Action1000000019)
                {
                    RunObject = page "Alternative Address List";
                    Caption = '&Alternative Addresses';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Addresses;
                }
                action(Action1000000018)
                {
                    RunObject = page "Employee Relatives";
                    Caption = '&Relatives';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Relatives;
                }
                action(Action1000000017)
                {
                    RunObject = page "Misc. Article Information";
                    Caption = 'Mi&sc. Article Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Filed;
                }
                action(Action1000000016)
                {
                    RunObject = page "Confidential Information";
                    Caption = '&Confidential Information';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Lock;
                }
                action(Action1000000015)
                {
                    RunObject = page "Employee Qualifications";
                    Caption = 'Q&ualifications';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Certificate;
                }
                action(Action1000000014)
                {
                    RunObject = page "Employee Absences";
                    Caption = 'A&bsences';
                    RunPageLink = "Employee No." = field("No.");
                    Image = Absence;
                }
                separator(Action1000000013)
                {
                }
                action(Action1000000012)
                {
                    RunObject = page "Empl. Absences by Categories";
                    Caption = 'Absences by Ca&tegories';
                    RunPageLink = "No." = field("No."), "Employee No. Filter" = field("No.");
                    Image = AbsenceCategory;
                }
                action(Action1000000011)
                {
                    RunObject = page "Misc. Articles Overview";
                    Caption = 'Misc. Articles &Overview';
                    Image = FiledOverview;
                }
                action(Action1000000010)
                {
                    RunObject = page "Confidential Info. Overview";
                    Caption = 'Co&nfidential Info. Overview';
                    Image = ConfidentialOverview;
                }
                separator(Action1000000009)
                {
                }
                action(Action1000000008)
                {
                    Caption = 'Online Map';
                    Image = Map;

                    trigger OnAction()
                    begin
                        DisplayMap;
                    end;
                }
            }
            group(Action1000000007)
            {
                Caption = '&Purchases';
                Image = Purchasing;
            }
            action(Action1000000006)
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
            action(Action1000000005)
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
            action(Action1000000004)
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
            separator(Action1000000002)
            {
            }
            action(Action1000000001)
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
        CustomizedCalEntry: Record "Customized Calendar Entry";
        CustomizedCalendar: Record "Customized Calendar Change";
        MapPointVisible: Boolean;
        ContactEditable: Boolean;
        SocialListeningSetupVisible: Boolean;
        SocialListeningVisible: Boolean;
        OpenApprovalEntriesExistCurrUser: Boolean;
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        Payperiod: Record "Payroll PeriodX";
        DirectorRec: Record Vendor;
        CurrentMonth: Date;
        Boardofdirectors: Record "Board Of Directors";

    procedure GetSelectionFilter(): Text
    var
        Vend: Record Vendor;
        SelectionFilterManagement: Codeunit SelectionFilterManagement;
    begin
        CurrPage.SETSELECTIONFILTER(Vend);
        EXIT(SelectionFilterManagement.GetSelectionFilterForVendor(Vend));
    end;

    procedure SetSelection(var Vend: Record Vendor)
    begin
        CurrPage.SETSELECTIONFILTER(Vend);
    end;

    local procedure SetSocialListeningFactboxVisibility()
    var
        // BC29: Codeunit 'Social Listening Management' is missing
        // SocialListeningMgt: Codeunit "Social Listening Management";
    begin
        // BC29: Social Listening was removed. SocialListeningMgt.GetVendFactboxVisibility(Rec,SocialListeningSetupVisible,SocialListeningVisible);
    end;

    trigger OnAfterGetRecord()
    begin
        SetSocialListeningFactboxVisibility
    end;
}
