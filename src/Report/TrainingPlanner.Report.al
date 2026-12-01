report 69124 "Training Planner"
{
    DefaultRenderingLayout = RDLCLayout;

    dataset
    {
        dataitem("HR Training Needs"; "Training Needs")
        {
            DataItemTableView = where(Status = const(Approved));
            column(Name; "HR Training Needs"."No.")
            {
            }
            column(TrainingCourse; "HR Training Needs".Description)
            {
            }
            column(Participants; "HR Training Needs"."Training Applicants")
            {
            }
            column(Duration; "HR Training Needs".Duration)
            {
            }
            column(January; Jan)
            {
            }
            column(February; Feb)
            {
            }
            column(March; March)
            {
            }
            column(April; Apr)
            {
            }
            column(May; May)
            {
            }
            column(June; June)
            {
            }
            column(July; July)
            {
            }
            column(August; Aug)
            {
            }
            column(September; Sept)
            {
            }
            column(October; Oct)
            {
            }
            column(November; Nov)
            {
            }
            column(December; Dec)
            {
            }

            trigger OnAfterGetRecord()
            begin
                Jan:=0;
                Feb:=0;
                March:=0;
                Apr:=0;
                May :=0;
                June :=0;
                July :=0;
                Aug :=0;
                Sept :=0;
                Oct :=0;
                Nov :=0;
                Dec :=0;

                Needs.RESET;
                Needs.SETRANGE(Needs."No.","No.");
                IF Needs.FIND('-') THEN BEGIN
                IF Needs."Start Date"<>0D THEN BEGIN
                Month:=DATE2DMY(Needs."Start Date",2);
                IF Month=1 THEN Jan:=1;
                IF Month=2 THEN Feb:=1;
                IF Month=3 THEN March:=1;
                IF Month=4 THEN Apr:=1;
                IF Month=5 THEN May :=1;
                IF Month=6 THEN June :=1;
                IF Month=7 THEN July :=1;
                IF Month=8 THEN Aug :=1;
                IF Month=9 THEN Sept :=1;
                IF Month=10 THEN Oct :=1;
                IF Month=11 THEN Nov :=1;
                IF Month=12 THEN Dec :=1;
                //END;

                IF Needs."End Date"-Needs."Start Date">30 THEN

                MOnths:=(Needs."End Date"-Needs."Start Date")/29 ;
                MOnths:=MOnths-1;
                WHILE  MOnths > 0 DO BEGIN
                //MESSAGE('%1,%2',MOnths,Needs."Start Date");
                //Needs.RESET;
                //Needs.SETRANGE(Needs.Code,"HR Training Needs".Code);
                //IF Needs.FIND('-') THEN BEGIN
                //IF Needs."Start Date"<>0D THEN BEGIN
                Month:=DATE2DMY(Needs."Start Date",2);
                IF Month=1 THEN Jan:=1;
                IF Month=2 THEN Feb:=1;
                IF Month=3 THEN March:=1;
                IF Month=4 THEN Apr:=1;
                IF Month=5 THEN May :=1;
                IF Month=6 THEN June :=1;
                IF Month=7 THEN July :=1;
                IF Month=8 THEN Aug :=1;
                IF Month=9 THEN Sept :=1;
                IF Month=10 THEN Oct :=1;
                IF Month=11 THEN Nov :=1;
                IF Month=12 THEN Dec :=1;
                Needs."Start Date":=CALCDATE('1M',Needs."Start Date");
                MOnths:=MOnths-1;
                END
                END;
                END
            end;
        }
    }

    rendering
    {
        layout(RDLCLayout)
        {
            Type = RDLC;
            LayoutFile = './src/Report/Layouts/TrainingPlanner.rdlc';
        }
    }

    var
        Jan: Integer;
        Feb: Integer;
        March: Integer;
        Apr: Integer;
        May: Integer;
        June: Integer;
        July: Integer;
        Aug: Integer;
        Sept: Integer;
        Oct: Integer;
        Nov: Integer;
        Dec: Integer;
        Needs: Record "Training Needs";
        Month: Integer;
        MOnths: Decimal;

    procedure Calc()
    begin
    end;

    procedure Test()
    begin
    end;
}
