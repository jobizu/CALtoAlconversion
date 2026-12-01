page 80004 "Annual Reporting Codes"
{
    DeleteAllowed = false;
    SourceTable = "Annual Reporting Codes";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field(Code; Code)
                {
                }
                field(Description; Description)
                {
                }
                field("Reporting Start Date"; "Reporting Start Date")
                {
                }
                field("Reporting End Date"; "Reporting End Date")
                {
                }
                field("Current Year"; "Current Year")
                {
                }
                field("Annual Procurement Plan"; "Annual Procurement Plan")
                {
                }
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Create Quarterly Periods")
            {
                Promoted = true;
                Image = Allocate;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    StartDate:="Reporting Start Date";
                    EndDate:="Reporting End Date";
                    Q1:=CALCDATE('+1Q-1D',"Reporting Start Date");
                    I:=0;
                    WHILE I<4 DO BEGIN
                      IF I=0 THEN BEGIN
                        QStartDate:=StartDate;
                        QEndDate:=CALCDATE('CM',Q1);
                      END ELSE BEGIN
                        QStartDate:=QSDate;
                        QEndDate:=QCM;
                      END;

                      I:=I+1;
                      QCode:='Q'+FORMAT(I)+'-'+Code;
                      Des:=Code+' '+'QUARTER'+' '+FORMAT(I);

                       //For Insersting
                      Qperiods.INIT;
                      Qperiods.Code:=QCode;
                      Qperiods."Year Code":=Code;
                      Qperiods.Description:=Description;
                      Qperiods."Reporting Start Date":=QStartDate;
                      Qperiods."Reporting End Date":=QEndDate;
                      Qperiods.INSERT(TRUE);

                      //For Pushing to next Quarter
                      QSDate:=CALCDATE('+1Q',QStartDate);
                      QEDate:=CALCDATE('+1Q-1D',QEndDate);
                      QCM:=CALCDATE('CM',QEDate);
                    END;

                    MESSAGE('%1 Quarter Periods Created Successfuly ',Code);
                end;
            }
            action("Quarterly Reporting Periods")
            {
                RunObject = page "Quarterly Reporting Periods";
                RunPageLink = "Year Code" = field(Code);
                Promoted = true;
                Image = Period;
                PromotedCategory = Process;
            }
        }
    }

    var
        StartDate: Date;
        EndDate: Date;
        I: Integer;
        QCode: Code[20];
        Des: Code[50];
        QStartDate: Date;
        QEndDate: Date;
        QSDate: Date;
        QEDate: Date;
        Q1: Date;
        QCMEndDate: Date;
        QCM: Date;
        Qperiods: Record "Quarterly Reporting Periods";
}
