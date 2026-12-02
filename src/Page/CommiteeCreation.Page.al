page 70046 "Commitee Creation"
{
    SourceTable = "Tender Commitee Appointment1";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1000000000)
            {
                Caption = 'General';
                field("Appointment No"; "Appointment No")
                {
                }
                field("Tender/Quotation No"; "Tender/Quotation No")
                {
                }
                field(Title; Title)
                {
                }
                field("Committee ID"; "Committee ID")
                {
                }
                field("Committee Name"; "Committee Name")
                {
                }
                field("Creation Date"; "Creation Date")
                {
                }
                field(Description; Description)
                {
                }
                field("User ID"; "User ID")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                    Editable = false;
                }
                field("No of Members"; "No of Members")
                {
                }
                field("Deadline For Report Submission"; "Deadline For Report Submission")
                {
                    Caption = 'Invitation Date';
                }
                field(Location; Location)
                {
                }
            }
            part(Control1000000016; "Commitee Members")
            {
                SubPageLink = "Appointment No" = field("Appointment No");
                SubPageView = sorting("Appointment No", "Employee No");
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action13)
            {
                Caption = 'Committee ';
            }
            action(Print)
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Print;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    thisrec.RESET;
                    thisrec.SETFILTER("Appointment No","Appointment No");
                    IF thisrec.FINDSET THEN BEGIN
                       REPORT.RUN(70031,TRUE,FALSE,thisrec);

                    END;
                end;
            }
            action(PrintPDF)
            {
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = PrintAcknowledgement;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    rfqname:="Appointment No";
                    rfqname2:="Tender/Quotation No";
                    rfqname:=CONVERTSTR(rfqname,'/','_');
                    rfqname:=CONVERTSTR(rfqname,'\','_');
                    thepdffilename:=PurchSetup."RFQ Documents Path"+(FORMAT(rfqname))+'_'+rfqname2+'.pdf';
                    CLEAR(thepdffilename);
                    //saveCommiteeReport(Rec);

                    PurchSetup.GET;

                    rfqname2:=CONVERTSTR(rfqname2,'/','_');
                    rfqname2:=CONVERTSTR(rfqname2,'\','_');
                    HYPERLINK(PurchSetup."RFQ Documents Path"+(FORMAT(rfqname))+'_'+rfqname2+'.pdf');
                end;
            }
            action("Send Approval Request")
            {
                Promoted = true;
                Visible = false;
                Enabled = false;
                PromotedIsBig = true;
                Image = Approve;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    /*//======================Checking if it has members
                    committemembers.RESET;
                    committemembers.SETFILTER("Appointment No","Appointment No");
                    IF NOT committemembers.FINDSET THEN BEGIN
                       ERROR('Please Add Committee Members!');
                    END;


                      IF CustomApprovalMgt.CheckCommitteeApprovalPossible(Rec) THEN
                      CustomApprovalMgt.OnSendCommitteeDocForApproval(Rec);

                    //================================================*/


                    //=====================================DBMS Connections====================================================
                    /*"Attached?":=FALSE;
                    GLSetup.RESET;
                    GLSetup.GET;
                    GLSetup.TESTFIELD("DBMS Host Server");
                    GLSetup.TESTFIELD("DMS DB Link");
                    GLSetup.TESTFIELD("DBMS Staging DB");
                    GLSetup.TESTFIELD("Imprest DB Table");

                    ServerName:=GLSetup."DBMS Host Server";
                    NAVDB:=GLSetup."DBMS Staging DB";
                    //ServerName:='192.168.230.11';
                    //BDUserID:='navdb';
                    //BDUserID:='LAPTOP-L7NM5T6N\Attain';
                    //BDPW:='100Bags!';
                    //ERROR('%1..%2',ServerName,NAVDB);
                    //ConnectionString:='Data Source='+ServerName+'Initial Catalog='+NAVDB+'Trusted_Connection=True';
                    ConnectionString:='Data Source='+ServerName+';Initial Catalog='+NAVDB+';Trusted_Connection=True';
                    //ConnectionString:='Data Source='+ServerName+';Initial Catalog='+NAVDB+';UID='+BDUserID+';Pwd='+BDPW+';';

                    SQLConnection:=SQLConnection.SqlConnection(ConnectionString);
                    SQLConnection.Open;
                    //ERROR('...');
                    SQLCommand:=SQLConnection.CreateCommand();
                    Docnobd2:=STRSUBSTNO(Docnobd,"Appointment No");
                    SQLStt:=STRSUBSTNO(BDSTT,GLSetup."DMS DB Link",GLSetup."Imprest DB Table",Docnobd2);
                    //ERROR(SQLStt);//sql statement
                    SQLCommand.CommandText:=SQLStt;
                    SQReader:=SQLCommand.ExecuteReader;
                    WHILE SQReader.Read() DO BEGIN
                        //MESSAGE('%1...%2',FORMAT(SQReader.GetString(1)),FORMAT(SQReader.GetString(2)));
                        "Attached?":=TRUE;
                    END;

                    SQLConnection.Close;
                    CLEAR(SQReader);
                    CLEAR(SQLCommand);
                    CLEAR(SQLConnection);
                    //ERROR('');
                    IF "Attached?"=FALSE THEN BEGIN
                      // ERROR('Please add attachments First!');
                    END;
                    //========================================================================================================

                    commiterec.RESET;
                    commiterec.SETFILTER("Appointment No","Appointment No");
                    IF NOT commiterec.FINDSET THEN BEGIN
                       ERROR('Please add Committee Members!');
                    END;



                    IF approvalsmgmt.CheckERCComReqApprovalsWorkflowEnabled(Rec) THEN
                      approvalsmgmt.OnSendERCComReqForApproval(Rec);
                      */

                      /*IF ApprovalMgt.CheckTenderCommApprovalPossible(Rec) THEN
                      ApprovalMgt.OnSendTenderCommDocForApproval(Rec);*/
                end;
            }
            action("Cancel Approval Request")
            {
                Promoted = true;
                Visible = false;
                Enabled = false;
                PromotedIsBig = true;
                Image = CancelApprovalRequest;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    IF Status<>Status::Released THEN ;
                    //approvalsmgmt.GetApprovalCommentERC(Rec,0,"Appointment No");
                end;
            }
            action(SendApprovalRequest)
            {
                Caption = 'Send A&pproval Request';
                Promoted = true;
                Enabled = NOT OpenApprovalEntriesExist;
                Image = SendApprovalRequest;
                PromotedCategory = Category9;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                begin
                    TESTFIELD(Location);
                    TESTFIELD(Description);


                    //======================Checking if it has members
                    committemembers.RESET;
                    committemembers.SETFILTER("Appointment No","Appointment No");
                    IF NOT committemembers.FINDSET THEN BEGIN
                       ERROR('Please Add Committee Members!');
                    END;

                    IF CustomApprovalMgt.CheckCommitteeApprovalPossible(Rec) THEN
                      CustomApprovalMgt.OnSendCommitteeDocForApproval(Rec);

                    //================================================
                end;
            }
            action(CancelApprovalRequest)
            {
                Caption = 'Cancel Approval Re&quest';
                Promoted = true;
                Enabled = OpenApprovalEntriesExist;
                Image = Cancel;
                PromotedCategory = Category9;

                trigger OnAction()
                var
                    ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                    CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                begin

                    CustomApprovalsMgmt.OnCancelCommitteeDocApprovalRequest(Rec);
                end;
            }
            action("DMS Link")
            {
                Promoted = true;
                Visible = false;
                PromotedIsBig = true;
                Image = Web;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    GLSetup.GET();
                    Link:=GLSetup."DMS Link"+"Appointment No";
                    HYPERLINK(Link);
                end;
            }
            action("Approval Entries")
            {
                RunObject = page "Approval Entries";
                Promoted = false;
                Image = Approvals;
                RunPageMode = View;
            }
            group(Action31)
            {
                Caption = 'Approval';
                Image = Alerts;
                action(Approve)
                {
                    Caption = 'Approve';
                    ToolTip = 'Approve the requested changes.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Approve;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.ApproveRecordApprovalRequest(RECORDID);
                        //CurrPage.CLOSE;
                    end;
                }
                action(Reject)
                {
                    Caption = 'Reject';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    PromotedIsBig = true;
                    Image = Reject;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.RejectRecordApprovalRequest(RECORDID);
                        //ApprovalsMgmt.GetApprovalCommentERC(Rec,1,"Appointment No");
                        //CurrPage.CLOSE;
                    end;
                }
                action(Delegate)
                {
                    Caption = 'Delegate';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = OpenApprovalEntriesExistForCurrUser;
                    Image = Delegate;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.DelegateRecordApprovalRequest(RECORDID);
                        //CurrPage.CLOSE;
                    end;
                }
                action(Comment)
                {
                    Caption = 'Comments';
                    ToolTip = 'View or add comments for the record.';
                    ApplicationArea = Suite;
                    Promoted = true;
                    Visible = NOT OpenApprovalEntriesExist;
                    Image = ViewComments;
                    PromotedCategory = Category4;
                    PromotedOnly = true;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
                action(Comment1)
                {
                    Caption = 'Comments1';
                    ApplicationArea = Suite;
                    Visible = true;
                    Image = ViewComments;

                    trigger OnAction()
                    var
                        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
                        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
                    begin
                        ApprovalsMgmt.GetApprovalComment(Rec);
                    end;
                }
            }
        }
    }

    var
        ApprovalMgt: Codeunit "Approvals Mgmt.";
        CustomApprovalMgt: Codeunit "Custom Approvals Mgmt.";
        approvalsmgmt: Codeunit "Approvals Mgmt.";
        OpenApprovalEntriesExistForCurrUser: Boolean;
        approvalentry: Record "Approval Entry";
        OpenApprovalEntriesExistForCurrUser2: Boolean;
        i: Integer;
        approvalentries: Record "Approval Entry";
        CUST: Record Customer;
        Internationalsee: Boolean;
        Localsee: Boolean;
        dotnetvalue: DotNet "Microsoft.VisualBasic.Interaction";
        commentmsg: Text;
        commentline: Record "Approval Comment Line";
        // BC29: DotNet 'System.Data.SqlClient.SqlConnection' is missing
        // SQLConnection: DotNet "System.Data.SqlClient.SqlConnection";
        // BC29: DotNet 'System.Data.SqlClient.SqlCommand' is missing
        // SQLCommand: DotNet "System.Data.SqlClient.SqlCommand";
        // BC29: DotNet 'System.Data.SqlClient.SqlDataReader' is missing
        // SQReader: DotNet "System.Data.SqlClient.SqlDataReader";
        ServerName: Text;
        NAVDB: Text;
        ConnectionString: Text;
        BDUserID: Text;
        BDPW: Text;
        SQLStt: Text;
        "Attached?": Boolean;
        Docnobd2: Text;
        GLSetup: Record "General Ledger Setup";
        Link: Text;
        commiterec: Record "Commitee Members";
        thisrec: Record "Tender Commitee Appointment1";
        thisrecord: Record "Tender Commitee Appointment1";
        rfqname: Text;
        rfqname2: Text;
        PurchSetup: Record "Purchases & Payables Setup";
        thepdffilename: Text;
        committemembers: Record "Commitee Members";
        BDSTT: Label 'SELECT * FROM %1%2 WHERE [CONTACTS]=''%3''';
        BDSTT2: Label 'SELECT * FROM [ERC2017].dbo.[ERC$Customer] where [No_]=''%1''';
        BDSTT3: Label 'SELECT * FROM [192.168.230.11].[DMSDB].[dbo].[CF_IMPREST]';
        BDSTT4: Label 'SELECT * FROM OPENQUERY([192.168.230.11],''%1'')';
        BDSTT41: Label 'SELECT * FROM [DMSDB].[dbo].[CF_IMPREST]';
        Docnobd: Label '%1';
        OpenApprovalEntriesExist: Boolean;
        ShowWorkflowStatus: Boolean;
        Attachmentrec: Record "Document Attachment";
        CanCancelApprovalForRecord: Boolean;
        DocumentIsPosted: Boolean;
        CanRequestApprovalForFlow: Boolean;
        CanCancelApprovalForFlow: Boolean;

    local procedure SetControlAppearance()
    var
        ApprovalsMgmt: Codeunit "Approvals Mgmt.";
        CustomApprovalsMgmt: Codeunit "Custom Approvals Mgmt.";
    begin
        OpenApprovalEntriesExist := ApprovalsMgmt.HasOpenApprovalEntries(RECORDID);
        OpenApprovalEntriesExistForCurrUser := ApprovalsMgmt.HasOpenApprovalEntriesForCurrentUser(RECORDID);
    end;

    // TODO: DotNet event trigger not converted: EVENT SQLCommand@1019::StatementCompleted@59(sender@1001 : Variant;e@1000 : DotNet "'System.Data, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.Data.StatementCompletedEventArgs");
    /*

    */

    // TODO: DotNet event trigger not converted: EVENT SQLCommand@1019::Disposed@60(sender@1001 : Variant;e@1000 : DotNet "'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.EventArgs");
    /*

    */

    // TODO: DotNet event trigger not converted: EVENT SQLConnection@1020::InfoMessage@53(sender@1001 : Variant;e@1000 : DotNet "'System.Data, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.Data.SqlClient.SqlInfoMessageEventArgs");
    /*

    */

    // TODO: DotNet event trigger not converted: EVENT SQLConnection@1020::StateChange@54(sender@1001 : Variant;e@1000 : DotNet "'System.Data, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.Data.StateChangeEventArgs");
    /*

    */

    // TODO: DotNet event trigger not converted: EVENT SQLConnection@1020::Disposed@55(sender@1001 : Variant;e@1000 : DotNet "'mscorlib, Version=4.0.0.0, Culture=neutral, PublicKeyToken=b77a5c561934e089'.System.EventArgs");
    /*

    */
}
