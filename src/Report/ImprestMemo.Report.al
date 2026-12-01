report 57001 "Imprest Memo"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("Imprest Memo"; "Imprest Memo")
        {
            PrintOnlyIfDetail = false;
            RequestFilterFields = "No.", Project;
            column(Job_ImprestMemo; "Imprest Memo".Job)
            {
            }
            column(JobTask_ImprestMemo; "Imprest Memo"."Job  Task")
            {
            }
            column(JobName_ImprestMemo; "Imprest Memo"."Job Name")
            {
            }
            column(JobTaskName_ImprestMemo; "Imprest Memo"."Job Task Name")
            {
            }
            column(JobTaskBudget_ImprestMemo; "Imprest Memo"."Job Task Budget")
            {
            }
            column(JobTaskRemainingAmount_ImprestMemo; "Imprest Memo"."Job Task Remaining Amount")
            {
            }
            column(No_ImprestMemo; "Imprest Memo"."No.")
            {
            }
            column(Date_ImprestMemo; "Imprest Memo".Date)
            {
            }
            column(Project_ImprestMemo; "Imprest Memo".Project)
            {
            }
            column(ProjectDescription_ImprestMemo; "Imprest Memo"."Project Description")
            {
            }
            column(Objective_ImprestMemo; ObjText)
            {
            }
            column(TermsofReference_ImprestMemo; TORText)
            {
            }
            column(Requestor_ImprestMemo; "Imprest Memo".Requestor)
            {
            }
            column(RequestorName_ImprestMemo; "Imprest Memo"."Requestor Name")
            {
            }
            column(TotalSubsistenceAllowance_ImprestMemo; "Imprest Memo"."Total Subsistence Allowance")
            {
            }
            column(VoteItem_ImprestMemo; "Imprest Memo"."Vote Item")
            {
            }
            column(VoteAmount_ImprestMemo; "Imprest Memo"."Vote Amount")
            {
            }
            column(ActualtoDate_ImprestMemo; "Imprest Memo"."Actual to Date")
            {
            }
            column(Commitments_ImprestMemo; "Imprest Memo".Commitments)
            {
            }
            column(VoteItemDesc_ImprestMemo; "Imprest Memo"."Vote Item Desc.")
            {
            }
            column(TotalFuelCost_ImprestMemo; "Imprest Memo"."Total Fuel Costs")
            {
            }
            column(TotalMaintenanceCost_ImprestMemo; "Imprest Memo"."Total Maintenance Costs")
            {
            }
            column(TotalCasualsCost_ImprestMemo; "Imprest Memo"."Total Casuals Cost")
            {
            }
            column(TotalTransportCosts_ImprestMemo; "Imprest Memo"."Total Transport Costs")
            {
            }
            column(TotalOtherCosts_ImprestMemo; "Imprest Memo"."Total Other Costs")
            {
            }
            column(Subject_ImprestMemo; "Imprest Memo".Subject)
            {
            }
            column(Status_ImprestMemo; "Imprest Memo".Status)
            {
            }
            column(Posted_ImprestMemo; "Imprest Memo".Posted)
            {
            }
            column(GlobalDimension1Code_ImprestMemo; "Imprest Memo"."Global Dimension 1 Code")
            {
            }
            column(GlobalDimension2Code_ImprestMemo; "Imprest Memo"."Global Dimension 2 Code")
            {
            }
            column(DatetimePosted_ImprestMemo; "Imprest Memo"."Datetime Posted")
            {
            }
            column(PostedBy_ImprestMemo; "Imprest Memo"."Posted By")
            {
            }
            column(NoSeries_ImprestMemo; "Imprest Memo"."No. Series")
            {
            }
            column(Currency_ImprestMemo; "Imprest Memo"."Currency Code")
            {
            }
            column(DateFilter_ImprestMemo; "Imprest Memo"."Date Filter")
            {
            }
            column(WorkTypeFilter_ImprestMemo; "Imprest Memo"."Work Type Filter")
            {
            }
            column(ProjectTask_ImprestMemo; "Imprest Memo"."Project Task")
            {
            }
            column(ProjectTaskDescription_ImprestMemo; "Imprest Memo"."Project Task Description")
            {
            }
            column(ProjectMaintenanceCosts_ImprestMemo; "Imprest Memo"."Project Maintenance Costs")
            {
            }
            column(ProjectLeadCosts_ImprestMemo; "Imprest Memo"."Project Lead Costs")
            {
            }
            column(ProjectBudget_ImprestMemo; "Imprest Memo"."Project Budget")
            {
            }
            column(CompanyLogo; CompanyInfo.Picture)
            {
            }
            column(CompanyName; CompanyInfo.Name)
            {
            }
            column(CompanyAddress; CompanyInfo.Address)
            {
            }
            column(CompanyAddress2; CompanyInfo."Address 2")
            {
            }
            column(CompanyPostCode; CompanyInfo."Post Code")
            {
            }
            column(CompanyCity; CompanyInfo.City)
            {
            }
            column(CompanyPhone; CompanyInfo."Phone No.")
            {
            }
            column(TotalProjectBudget_ImprestMemo; "Imprest Memo"."Project Budget")
            {
            }
            column(TotalUsageCosts_ImprestMemo; "Imprest Memo"."Actual Project Costs")
            {
            }
            column(BudgetCommitments_ImprestMemo; "Imprest Memo"."Total Budget Commitments")
            {
            }
            column(AvailableFunds_ImprestMemo; "Imprest Memo"."Available Funds")
            {
            }
            column(PreparedBy; UserSetup."Employee Name")
            {
            }
            column(DatePrepared; ApproverDate[1])
            {
            }
            column(PreparedBy_Signature; UserSetup.Picture)
            {
            }
            column(ExaminedBy; UserSetup1."Employee Name")
            {
            }
            column(DateApproved; ApproverDate[2])
            {
            }
            column(ExaminedBy_Signature; UserSetup1.Picture)
            {
            }
            column(VBC; UserSetup2."Employee Name")
            {
            }
            column(VBCDate; ApproverDate[3])
            {
            }
            column(VBC_Signature; UserSetup2.Picture)
            {
            }
            column(Authorizer; UserSetup3."Employee Name")
            {
            }
            column(DateAuthorized; ApproverDate[4])
            {
            }
            column(Authorizer_Signature; UserSetup3.Picture)
            {
            }
            column(Approved_By; UserSetup4."Employee Name")
            {
            }
            column(Date_Approved; ApproverDate[5])
            {
            }
            column(Approver_Signature; UserSetup4.Picture)
            {
            }
            dataitem(ProjectTeam; "Project Members")
            {
                DataItemTableView = where(Type = const(Person));
                PrintOnlyIfDetail = false;
                DataItemLink = "Imprest Memo No." = field("No.");
                column(No_ProjectTeam; ProjectTeam."No.")
                {
                }
                column(Name_ProjectTeam; ProjectTeam.Name)
                {
                }
                column(JobGroup_ProjectTeam; ProjectTeam."Job Group")
                {
                }
                column(JobTitle_ProjectTeam; ProjectTeam."Job Title")
                {
                }
                column(TotalEntitlement_ProjectTeam; ProjectTeam."Total Entitlement")
                {
                }
                column(Entitlement_ProjectTeam; ProjectTeam."Entitlement")
                {
                }
                column(OutstandingAmount_ProjectTeam; ProjectTeam."Outstanding Amount")
                {
                }
                column(TaskstoCarryOut_ProjectTeam; ProjectTeam."Tasks to Carry Out")
                {
                }
                column(ExpectedOutput_ProjectTeam; ProjectTeam."Expected Output")
                {
                }
                column(UnitofMeasure_ProjectTeam; ProjectTeam."Unit of Measure")
                {
                }
                column(Delivery_ProjectTeam; ProjectTeam.Delivery)
                {
                }
                column(WorkType_ProjectTeam; ProjectTeam."Work Type")
                {
                }
                column(TimePeriod_ProjectTeam; ProjectTeam."Time Period")
                {
                }
                column(Type_ProjectTeam; ProjectTeam.Type)
                {
                }
                column(LastMaintenanceCost_ProjectTeam; ProjectTeam."Last Maintenance Cost")
                {
                }
                column(ExpectedMaintenanceCost_ProjectTeam; ProjectTeam."Expected Maintenance Cost")
                {
                }
                column(BankName_ProjectTeam; BankName)
                {
                }
                column(BankBranchName_ProjectTeam; BankBranch)
                {
                }
                column(BankAccountNumber_ProjectTeam; BankAccNo)
                {
                }
                column(ProjectLead_ProjectTeam; ProjectTeam."Project Lead")
                {
                }
                column(ProjectLeadCosts_ProjectTeam; ProjectTeam."Project Lead Costs")
                {
                }
                column(Posted_ProjectTeam; ProjectTeam.Posted)
                {
                }
                column(Linked_ProjectTeam; ProjectTeam.Linked)
                {
                }
                column(Project_ProjectTeam; ProjectTeam.Project)
                {
                }
                column(Task_ProjectTeam; ProjectTeam."Task No.")
                {
                }

                trigger OnAfterGetRecord()
                begin
                    BankAccNo:='';
                      BankBranch:='';
                      BankName:='';

                    IF Cust.GET(ProjectTeam."No.") THEN BEGIN
                      Cust.CALCFIELDS(Cust."Bank Branch Name",Cust."Bank Name");
                    BankAccNo:=Cust."Bank Account Number";
                      BankBranch:=Cust."Bank Branch Name";
                      BankName:=Cust."Bank Name";



                    END;
                end;
            }
            dataitem(Fuel; "Project Members")
            {
                DataItemTableView = where(Type = const(Machine), "Expense Type" = const(Fuel));
                PrintOnlyIfDetail = false;
                DataItemLink = "Imprest Memo No." = field("No.");
                column(No_Fuel; Fuel."No.")
                {
                }
                column(Name_Fuel; Fuel.Name)
                {
                }
                column(JobGroup_Fuel; Fuel."Job Group")
                {
                }
                column(JobTitle_Fuel; Fuel."Job Title")
                {
                }
                column(Entitlement_Fuel; Fuel."Entitlement")
                {
                }
                column(OutstandingAmount_Fuel; Fuel."Outstanding Amount")
                {
                }
                column(TaskstoCarryOut_Fuel; Fuel."Tasks to Carry Out")
                {
                }
                column(ExpectedOutput_Fuel; Fuel."Expected Output")
                {
                }
                column(UnitofMeasure_Fuel; Fuel."Unit of Measure")
                {
                }
                column(Delivery_Fuel; Fuel.Delivery)
                {
                }
                column(Tcosts; ProjectTeam."Transport Costs")
                {
                }
                column(WorkType_Fuel; Fuel."Work Type")
                {
                }
                column(Consumption_Rate; Fuel."Consumption Rate")
                {
                }
                column(TimePeriod_Fuel; Fuel."Time Period")
                {
                }
                column(Type_Fuel; Fuel.Type)
                {
                }
                column(LastMaintenanceCost_Fuel; Fuel."Last Maintenance Cost")
                {
                }
                column(ExpectedMaintenanceCost_Fuel; Fuel."Expected Maintenance Cost")
                {
                }
                column(BankCode_Fuel; Fuel."Bank Name")
                {
                }
                column(BankBranchCode_Fuel; Fuel."Bank Branch")
                {
                }
                column(BankAccountNumber_Fuel; Fuel."Bank Account Number")
                {
                }
                column(ProjectLead_Fuel; Fuel."Project Lead")
                {
                }
                column(ProjectLeadCosts_Fuel; Fuel."Project Lead Costs")
                {
                }
                column(Posted_Fuel; Fuel.Posted)
                {
                }
                column(Linked_Fuel; Fuel.Linked)
                {
                }
                column(Project_Fuel; Fuel.Project)
                {
                }
                column(Task_Fuel; Fuel."Task No.")
                {
                }
            }
            dataitem(Maintenance; "Project Members")
            {
                DataItemTableView = where(Type = const(Machine), "Expense Type" = const(Maintenance));
                PrintOnlyIfDetail = false;
                DataItemLink = "Imprest Memo No." = field("No.");
                column(No_Maintenance; Maintenance."No.")
                {
                }
                column(Name_Maintenance; Maintenance.Name)
                {
                }
                column(WorkType_Maintenance; Maintenance."Work Type")
                {
                }
                column(TaskNo_Maintenance; Maintenance."Task No.")
                {
                }
                column(LastMaintenanceCost; Maintenance."Last Maintenance Cost")
                {
                }
                column(QtyMileage_Maintenance; Maintenance."Time Period")
                {
                }
                column(ExpectedmaintenanceCost; Maintenance."Expected Maintenance Cost")
                {
                }
            }
            dataitem(Casuals; Casuals)
            {
                PrintOnlyIfDetail = false;
                DataItemLink = "Imprest Memo No." = field("No.");
                column(Type_Casuals; Casuals.Type)
                {
                }
                column(NoRequired_Casuals; Casuals."No. Required")
                {
                }
                column(WorkType_Casuals; Casuals."Work Type")
                {
                }
                column(NoofDays_Casuals; Casuals."No. of Days")
                {
                }
                column(Rate_Casuals; Casuals.Rate)
                {
                }
                column(Amount_Casuals; Casuals.Amount)
                {
                }
                column(Activity_Casuals; Casuals.Activity)
                {
                }
                column(ResourceNo_Casuals; Casuals."Resource No.")
                {
                }
                column(Posted_Casuals; Casuals.Posted)
                {
                }
                column(Linked_Casuals; Casuals.Linked)
                {
                }
                column(Project_Casuals; Casuals.Project)
                {
                }
                column(Task_Casuals; Casuals."Task No.")
                {
                }
            }
            dataitem("Other Costs"; "Other Costs")
            {
                PrintOnlyIfDetail = false;
                DataItemLink = "Imprest Memo No." = field("No.");
                column(Description_OtherCosts; "Other Costs".Description)
                {
                }
                column(QuantityRequired_OtherCosts; "Other Costs"."Quantity Required")
                {
                }
                column(NoofDays_OtherCosts; "Other Costs"."No. of Days")
                {
                }
                column(UnitCost_OtherCosts; "Other Costs"."Unit Cost")
                {
                }
                column(RequiredFor_OtherCosts; "Other Costs"."Required For")
                {
                }
                column(LineAmount_OtherCosts; "Other Costs"."Line Amount")
                {
                }
                column(WorkType_OtherCosts; "Other Costs"."Work Type")
                {
                }
                column(No_OtherCosts; "Other Costs"."No.")
                {
                }
                column(Posted_OtherCosts; "Other Costs".Posted)
                {
                }
                column(Linked_OtherCosts; "Other Costs".Linked)
                {
                }
                column(Type_OtherCosts; "Other Costs".Type)
                {
                }
                column(Project_OtherCosts; "Other Costs".Project)
                {
                }
                column(Task_OtherCosts; "Other Costs"."Task No.")
                {
                }
            }
            dataitem("Execution Plan"; "Execution Plan")
            {
                PrintOnlyIfDetail = false;
                DataItemLink = "Imprest Memo No." = field("No.");
                column(Day_Period_ExecutionPlan; "Execution Plan".Period)
                {
                }
                column(Activity_ExecutionPlan; "Execution Plan".Activity)
                {
                }
                column(Duration_ExecutionPlan; "Execution Plan".Duration)
                {
                }
                column(DailyOutputExecPlan; "Execution Plan".Output)
                {
                }
            }

            trigger OnPreDataItem()
            begin
                "Imprest Memo".CALCFIELDS("Imprest Memo"."Total Casuals Cost","Imprest Memo"."Total Fuel Costs","Imprest Memo"."Total Maintenance Costs",
                "Imprest Memo"."Total Other Costs", "Imprest Memo"."Total Subsistence Allowance");
                "Imprest Memo".CALCFIELDS("Imprest Memo"."Vote Amount","Imprest Memo".Commitments,"Imprest Memo"."Actual to Date");
            end;

            trigger OnAfterGetRecord()
            begin
                CALCFIELDS("Terms of Reference",Objective);
                "Terms of Reference".CREATEINSTREAM(Instr);
                TOR.READ(Instr);
                TORText:=FORMAT(TOR);
                Objective.CREATEINSTREAM(ObjInstr);
                Obj.READ(ObjInstr);
                ObjText:=FORMAT(Obj);

                //Convert Project Objectives from BLOB to TXT
                CALCFIELDS(Objective);
                Objective.CREATEINSTREAM(ObjInstr);
                Obj.READ(ObjInstr);

                IF ObjText<>FORMAT(TOR) THEN
                BEGIN
                 CLEAR(Objective);
                 CLEAR(Obj);
                 Obj.ADDTEXT(ObjText);
                 Objective.CREATEOUTSTREAM(ObjOutStr);
                 Obj.WRITE(ObjOutStr);
                END;
                //End of conversion..Project Objectives

                //Convert Terms Of Reference from BLOB to TXT
                CALCFIELDS("Terms of Reference");
                "Terms of Reference".CREATEINSTREAM(Instr);
                TOR.READ(Instr);

                IF TORText<>FORMAT(TOR) THEN
                BEGIN
                 CLEAR("Terms of Reference");
                 CLEAR(TOR);
                 TOR.ADDTEXT(TORText);
                 "Terms of Reference".CREATEOUTSTREAM(OutStr);
                 TOR.WRITE(OutStr);
                END;
                //End of conversion...Terms Of refernce



                //Ushindi....12/07/16
                //Approvals
                ApprovalEntries.RESET;
                ApprovalEntries.SETRANGE("Table ID",57008);
                ApprovalEntries.SETRANGE("Document No.","Imprest Memo"."No.");
                ApprovalEntries.SETRANGE(Status,ApprovalEntries.Status::Approved);
                IF ApprovalEntries.FIND('-') THEN BEGIN
                   i:=0;
                 REPEAT
                 i:=i+1;
                IF i=1 THEN BEGIN
                Approver[1]:=ApprovalEntries."Sender ID";
                ApproverDate[1]:=ApprovalEntries."Date-Time Sent for Approval";
                 IF UserSetup.GET(Approver[1]) THEN
                    UserSetup.CALCFIELDS(Picture);

                Approver[2]:=ApprovalEntries."Approver ID";
                ApproverDate[2]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup1.GET(Approver[2]) THEN
                    UserSetup1.CALCFIELDS(Picture);
                END;
                IF i=2 THEN
                BEGIN
                Approver[3]:=ApprovalEntries."Approver ID";
                ApproverDate[3]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup2.GET(Approver[3]) THEN
                    UserSetup2.CALCFIELDS(Picture);
                END;
                IF i=3 THEN
                BEGIN
                Approver[4]:=ApprovalEntries."Approver ID";
                ApproverDate[4]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup3.GET(Approver[4]) THEN
                    UserSetup3.CALCFIELDS(Picture);
                END;
                IF i=4 THEN
                BEGIN
                Approver[5]:=ApprovalEntries."Approver ID";
                ApproverDate[5]:=ApprovalEntries."Last Date-Time Modified";
                 IF UserSetup4.GET(Approver[5])THEN
                    UserSetup4.CALCFIELDS(Picture);
                END;
                UNTIL
                ApprovalEntries.NEXT=0;

                END;
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/ImprestMemo.rdlc';
        }
    }

    var
        CompanyInfo: Record "Company Information";
        TOR: BigText;
        Instr: InStream;
        OutStr: OutStream;
        TORText: Text;
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;
        TotalBudgetCommitments: Decimal;
        AvailableFunds: Decimal;
        ApprovalEntries: Record "Approval Entry";
        Approver: array[10] of Code[50];
        ApproverDate: array[10] of DateTime;
        UserSetup: Record "User Setup";
        UserSetup1: Record "User Setup";
        UserSetup2: Record "User Setup";
        UserSetup3: Record "User Setup";
        UserSetup4: Record "User Setup";
        i: Integer;
        BankAccNo: Code[20];
        BankName: Text[100];
        BankBranch: Text[100];
        Cust: Record Customer;
        ConsumptionsRate: Decimal;

    trigger OnInitReport()
    begin
        //Ushindi Changes
        //Indicate Logo
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;

    trigger OnPreReport()
    begin
        //Ushindi Changes
        //Indicate Logo
        CompanyInfo.GET;
        CompanyInfo.CALCFIELDS(CompanyInfo.Picture);
    end;
}
