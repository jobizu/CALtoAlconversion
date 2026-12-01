page 69023 "Salary pointers"
{
    SourceTable = "Salary Pointers";
    PageType = List;

    layout
    {
        area(Content)
        {
            repeater("Group")
            {
                field("Salary Scale"; "Salary Scale")
                {
                }
                field("Salary Pointer"; "Salary Pointer")
                {
                }
                field("Basic Pay int"; "Basic Pay int")
                {
                }
                field("Basic Pay"; "Basic Pay")
                {
                }
                field("Pointer Int"; "Pointer Int")
                {
                }
            }
        }
        area(FactBoxes)
        {
            systempart(Control1000000007; Outlook)
            {
            }
            systempart(Control1000000008; Notes)
            {
            }
            systempart(Control1000000009; MyNotes)
            {
            }
            systempart(Control1000000010; Links)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Generate Pointer Int")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = CalculateHierarchy;
                PromotedCategory = Process;

                trigger OnAction()
                var
                    SalaryScales: Record "Salary Scales";
                    SalaryPointers: Record "Salary Pointers";
                    i: Integer;
                begin
                    SalaryScales.RESET;
                    IF SalaryScales.FIND('-') THEN BEGIN
                      REPEAT
                        i:=0;
                        SalaryPointers.RESET;
                        SalaryPointers.SETCURRENTKEY("Basic Pay int");
                        SalaryPointers.SETASCENDING("Basic Pay int",TRUE);

                        SalaryPointers.SETRANGE(SalaryPointers."Salary Scale",SalaryScales.Scale);
                        IF SalaryPointers.FIND('-') THEN BEGIN
                          REPEAT
                            i+=1;
                            //MESSAGE('%1 - %2 := %3',SalaryScales.Scale,i,SalaryPointers."Basic Pay");
                            SalaryPointers."Pointer Int" := i;
                            SalaryPointers.MODIFY;
                          UNTIL SalaryPointers.NEXT=0;
                        END;
                      UNTIL SalaryScales.NEXT=0;
                    END;
                end;
            }
        }
    }
}
