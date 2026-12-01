page 80034 "Annual Strategy Workplan Card"
{
    SourceTable = "Annual Strategy Workplan";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                    Editable = false;
                }
                field(Description; Description)
                {
                }
                field("Strategy Plan ID"; "Strategy Plan ID")
                {
                }
                field("Year Reporting Code"; "Year Reporting Code")
                {
                }
                field("Start Date"; "Start Date")
                {
                }
                field("End Date"; "End Date")
                {
                }
            }
            part(Control9; "Strategy Workplan Lines")
            {
                SubPageLink = No = field(No);
                ToolTip = '<>';
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Suggest Activity Lines")
            {
                Promoted = true;
                Image = Suggest;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    StrategicAct.RESET;
                    StrategicAct.SETRANGE("Strategic Plan ID","Strategy Plan ID");
                    IF StrategicAct.FIND('-') THEN BEGIN
                       REPEAT
                         WPLines.INIT;
                         WPLines.No:=No;
                         WPLines."Strategy Plan ID":=StrategicAct."Strategic Plan ID";
                         WPLines."Activity ID":=StrategicAct.Code;
                         WPLines."Year Reporting Code":="Year Reporting Code";
                         WPLines.Description:=StrategicAct.Description;
                        // WPLines."Imported Annual Target Qty":=StrategicAct."Strategy Planned Target";
                        // WPLines.VALIDATE( WPLines."Imported Annual Target Qty");
                        //WPLines."Imported Annual Budget Est.":=StrategicAct."Planned Budget";
                        // WPLines.VALIDATE( WPLines."Imported Annual Budget Est.");
                         WPLines.INSERT(TRUE);
                       UNTIL StrategicAct.NEXT=0;
                      END;
                    MESSAGE('Work Plan Lines Populated Successfully');
                end;
            }
            separator(Action15)
            {
            }
            action("Export To Excel")
            {
                Promoted = true;
                Image = ExportToExcel;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    AnnualWorkPlan.RESET;
                    AnnualWorkPlan.SETRANGE(No,No);
                    IF AnnualWorkPlan.FIND('-') THEN BEGIN
                      XMLPORT.RUN(80000,TRUE,FALSE,AnnualWorkPlan);
                    END;
                end;
            }
            separator(Action16)
            {
            }
            action("Import To Excel")
            {
                Promoted = true;
                Image = ImportExcel;
                PromotedCategory = Process;

                trigger OnAction()
                begin

                    XMLPORT.RUN(80001);
                end;
            }
            action("Import From Excel_TobeUsed")
            {
                RunObject = report "Import Workplan Lines";
                Promoted = true;
                Visible = false;
                Image = ImportExcel;
                PromotedCategory = Process;
            }
            separator(Action17)
            {
            }
            action("Post Targets")
            {
                Promoted = true;
                Image = Post;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    WPlanLines.RESET;
                    WPlanLines.SETRANGE(No,No);
                    IF WPlanLines.FIND('-') THEN BEGIN
                       REPEAT
                           fnPostPlanEntry(WPlanLines);
                         UNTIL WPlanLines.NEXT=0;
                      END;
                    MESSAGE('Targets Posted Successfully');
                end;
            }
            separator(Action19)
            {
            }
            action("Print Annual Plan")
            {
                Promoted = true;
                Image = Print;
                PromotedCategory = Category6;

                trigger OnAction()
                begin
                    SETRANGE(No,No);
                    REPORT.RUN(80002,TRUE,TRUE,Rec)
                end;
            }
        }
    }

    var
        WPLines: Record "Strategy Workplan Lines";
        StrategicAct: Record "Strategic Initiative";
        ServerFileName: Text;
        SheetName: Text;
        FIleManagement: Codeunit "File Management";
        Text0001: Label 'testing';
        ExcelExt: Text;
        AnnualWorkPlan: Record "Strategy Workplan Lines";
        StrategyEntry: Record "Strategy Sub_Activity Entry";
        WPlanLines: Record "Strategy Workplan Lines";
        I: Integer;
        ThemeID: Code[50];
        ObjectiveID: Code[50];
        StrategicInt: Record "Strategic Initiative";
        SourceType: Option "Strategic Plan","Perfomance Contract";
        YearCode: Record "Annual Reporting Codes";
        QYearCode: Record "Quarterly Reporting Periods";
        QCount: Integer;
        Q1: Code[20];
        Q1date: Date;
        Q2: Code[20];
        Q2date: Date;
        Q3: Code[20];
        Q3date: Date;
        Q4: Code[20];
        Q4date: Date;

    procedure fnPostPlanEntry(WPlanLines: Record "Strategy Workplan Lines")
    var
        StrategyEntry: Record "Strategy Sub_Activity Entry";
    begin
         StrategicInt.RESET;
         StrategicInt.SETRANGE(Code,WPlanLines."Activity ID");
         IF StrategicInt.FIND('-') THEN BEGIN
           ThemeID:=StrategicInt."Theme ID";
           ObjectiveID:=StrategicInt."Objective ID";
         END;

         QYearCode.RESET;
         QYearCode.SETRANGE("Year Code",WPlanLines."Year Reporting Code");
         IF QYearCode.FIND('-')  THEN BEGIN
           REPEAT
            QCount:=QCount+1;
               IF (QCount=1) THEN BEGIN
                 Q1:=QYearCode.Code;
                 Q1date:=QYearCode."Reporting Start Date";
               END;
               IF (QCount=2) THEN BEGIN
                 Q2:=QYearCode.Code;
                 Q2date:=QYearCode."Reporting Start Date";
               END;
               IF (QCount=3) THEN BEGIN
                 Q3:=QYearCode.Code;
                 Q3date:=QYearCode."Reporting Start Date";
               END;
               IF (QCount=4) THEN BEGIN
                 Q4:=QYearCode.Code;
                 Q4date:=QYearCode."Reporting Start Date";
               END;
           UNTIL QYearCode.NEXT=0;
         END;


        // I:=0;
         FOR I:=1 TO 4 DO BEGIN

             IF (I=1) THEN BEGIN
                   FnInsertEntry(WPlanLines."Strategy Plan ID",ThemeID,ObjectiveID,WPlanLines."Strategy Plan ID",WPlanLines."Activity ID",WPlanLines.Description,WPlanLines."Entry Type"::Planned,
                   "Year Reporting Code",Q1,Q1date,WPlanLines."Primary Directorate",WPlanLines."Primary Department",WPlanLines."Q1 Target",WPlanLines."Q1 Budget",
                   No,SourceType::"Strategic Plan");
                END;
             IF (I=2) THEN BEGIN
                   FnInsertEntry(WPlanLines."Strategy Plan ID",ThemeID,ObjectiveID,WPlanLines."Strategy Plan ID",WPlanLines."Activity ID",WPlanLines.Description,WPlanLines."Entry Type"::Planned,
                   "Year Reporting Code",Q2,Q2date,WPlanLines."Primary Directorate",WPlanLines."Primary Department",WPlanLines."Q2 Target",WPlanLines."Q2 Budget",
                   No,SourceType::"Strategic Plan");
                END;

             IF (I=3) THEN BEGIN
                   FnInsertEntry(WPlanLines."Strategy Plan ID",ThemeID,ObjectiveID,WPlanLines."Strategy Plan ID",WPlanLines."Activity ID",WPlanLines.Description,WPlanLines."Entry Type"::Planned,
                   "Year Reporting Code",Q3,Q3date,WPlanLines."Primary Directorate",WPlanLines."Primary Department",WPlanLines."Q3 Target",WPlanLines."Q3 Budget",
                   No,SourceType::"Strategic Plan");

                END;
             IF (I=4) THEN BEGIN
                   FnInsertEntry(WPlanLines."Strategy Plan ID",ThemeID,ObjectiveID,WPlanLines."Strategy Plan ID",WPlanLines."Activity ID",WPlanLines.Description,WPlanLines."Entry Type"::Planned,
                   "Year Reporting Code",Q4,Q4date,WPlanLines."Primary Directorate",WPlanLines."Primary Department",WPlanLines."Q4 Target",WPlanLines."Q4 Budget",
                   No,SourceType::"Strategic Plan");
                END;
         END;
    end;

    procedure FnInsertEntry(PlanID: Code[50]; ThemeID: Code[50]; ObjectiveID: Code[50]; StrategyID: Code[50]; Actitvityid: Code[50]; Description: Code[255]; EntryType: Option Planned,Actual; YearCode: Code[50]; QYearCode: Code[50]; PlanningDate: Date; PrimaryDirectorate: Code[100]; PrimaryDepartment: Code[100]; Quantity: Decimal; CostAmount: Decimal; Extdoc: Code[50]; SourceType: Option "Strategic Plan","Perfomance Contract")
    var
        StrategyEntry: Record "Strategy Sub_Activity Entry";
    begin

        StrategyEntry.INIT;
        StrategyEntry."Strategic Plan ID":=PlanID;
        StrategyEntry."Theme ID":=ThemeID;
        StrategyEntry."Objective ID":=ObjectiveID;
        StrategyEntry."Strategy ID":=StrategyID;
        StrategyEntry."Activity ID":=Actitvityid;
        StrategyEntry."Entry Description":=Description;
        StrategyEntry."Entry Type":=EntryType;
        StrategyEntry."Year Reporting Code":=YearCode;
        StrategyEntry."Quarter Reporting Code":=QYearCode;
        StrategyEntry."Planning Date":=PlanningDate;
        StrategyEntry."Primary Directorate":=PrimaryDirectorate;
        StrategyEntry."Primary Department":=PrimaryDepartment;
        StrategyEntry.Quantity:=Quantity;
        StrategyEntry."Cost Amount":=CostAmount;
        StrategyEntry."External Document No":=Extdoc;
        StrategyEntry."Source Type":=SourceType;
        StrategyEntry.INSERT(TRUE);
    end;

    trigger OnQueryClosePage(CloseAction: Action): Boolean
    var
        ExcelBuffer: Record "Excel Buffer";
    begin
    end;
}
