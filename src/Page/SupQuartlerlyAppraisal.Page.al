page 56207 "Sup Quartlerly Appraisal"
{
    Caption = 'Supervisor Quartlerly Appraisal';
    SourceTable = "Quarterly Appraisal";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(General)
            {
                field(No; No)
                {
                }
                field("Date created"; "Date created")
                {
                }
                field("Time Created"; "Time Created")
                {
                }
                field("Created By"; "Created By")
                {
                }
                field("Employee No"; "Employee No")
                {
                    Editable = false;
                }
                field("Employee Name"; "Employee Name")
                {
                    Editable = false;
                }
                field("Global Dimension 1 Code"; "Global Dimension 1 Code")
                {
                }
                field("Global Dimension 2 Code"; "Global Dimension 2 Code")
                {
                }
                field(Quarter; Quarter)
                {
                }
                field("Financial Year"; "Financial Year")
                {
                }
                field("Overall Quartely score"; "Overall Quartely score")
                {
                }
                field("Additional Assignment"; ObjText)
                {
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS("Additional Assignment");
                        "Additional Assignment".CREATEINSTREAM(ObjInstr);
                        Obj.READ(ObjInstr);

                        IF ObjText<>FORMAT(Obj) THEN
                        BEGIN
                         CLEAR("Additional Assignment");
                         CLEAR(Obj);
                         Obj.ADDTEXT(ObjText);
                         "Additional Assignment".CREATEOUTSTREAM(ObjOutStr);
                         Obj.WRITE(ObjOutStr);
                         //MODIFY;
                        END;
                    end;
                }
                field(Remarks; ObjText2)
                {
                    MultiLine = true;
                    ShowMandatory = true;

                    trigger OnValidate()
                    begin
                        CALCFIELDS(Remarks);
                        Remarks.CREATEINSTREAM(ObjInstr2);
                        Obj2.READ(ObjInstr2);

                        IF ObjText2<>FORMAT(Obj2) THEN
                        BEGIN
                         CLEAR(Remarks);
                         CLEAR(Obj2);
                         Obj2.ADDTEXT(ObjText2);
                         Remarks.CREATEOUTSTREAM(ObjOutStr2);
                         Obj2.WRITE(ObjOutStr2);
                         //MODIFY;
                        END;
                    end;
                }
                field("Supervisor Code"; "Supervisor Code")
                {
                    Editable = false;
                }
                field("Supervisor Name"; "Supervisor Name")
                {
                    Editable = false;
                }
                field("Supervisor Designation"; "Supervisor Designation")
                {
                    Editable = false;
                }
                field(Status; Status)
                {
                }
            }
            part(Control22; "Quarterly Appraisal Lines")
            {
                SubPageLink = "Appraisal No" = field(No);
            }
        }
        area(FactBoxes)
        {
            systempart(Control21; Notes)
            {
            }
        }
    }

    actions
    {
        area(Creation)
        {
            action("Send to the Supervisor")
            {

                trigger OnAction()
                begin
                    Status := Status::"Sent to supervisior";
                    MODIFY;
                end;
            }
        }
    }

    var
        Obj: BigText;
        ObjInstr: InStream;
        ObjOutStr: OutStream;
        ObjText: Text;
        Obj2: BigText;
        ObjInstr2: InStream;
        ObjOutStr2: OutStream;
        ObjText2: Text;
}
