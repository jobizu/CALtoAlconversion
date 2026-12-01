table 57009 "Project Members"
{

    fields
    {
        field(1; "Imprest Memo No."; Code[20])
        {
            TableRelation = "Imprest Memo";
        }
        field(2; "No."; Code[20])
        {
            TableRelation = if (Type = const(Person)) Resource where(Type = const(Person), Blocked = const(false)) else if (Type = const(Machine)) Resource where(Type = const(Machine));

            trigger OnValidate()
            begin
                IF ImprestMemo.GET("Imprest Memo No.") THEN;
                 IF "No."=ImprestMemo.Requestor THEN
                    "Project Lead":=TRUE
                 ELSE
                    "Project Lead":=FALSE;

                IF ResourceRec.GET("No.") THEN;
                Name:=ResourceRec.Name;
                "Job Group":=ResourceRec."Resource Group No.";
                CASE Type OF
                  Type::Person:
                    BEGIN
                      IF EmployeeRec.GET("No.") THEN
                      BEGIN
                        //Ushindi...Insert Bank Details

                       //***Added 15.01.2020 Hunaina
                        EmpLedgerEntry.RESET;
                        EmpLedgerEntry.SETRANGE("Employee No.", EmployeeRec."No.");
                        //EmpLedgerEntry.SETFILTER(EmpLedgerEntry."Journal Batch Name",'IMPVOU');
                        EmpLedgerEntry.SETRANGE(Reversed,FALSE);
                        IF EmpLedgerEntry.FINDSET THEN BEGIN
                          REPEAT
                        EmpLedgerEntry.CALCFIELDS("Remaining Amount");
                        TotalBal+=EmpLedgerEntry."Remaining Amount";
                        UNTIL EmpLedgerEntry.NEXT=0;
                        END;
                        //MESSAGE('R Amnt %1, Emp', TotalBal, EmpLedgerEntry."Employee No.");
                        IF (TotalBal*1)>0 THEN
                           ERROR('Please Surrender your outstanding imprest balance of  %1',TotalBal*-1);
                         // END;
                       /*
                       EmployeeRec.CALCFIELDS(EmployeeRec."Bank Name",EmployeeRec."Bank Branch Name",EmployeeRec.Balance);
                        IF (EmployeeRec.Balance*-1)>0 THEN
                           ERROR('Please Surrender your outstanding imprest balance of  %1',EmployeeRec.Balance*-1);*/ //Commented 15.01.2020

                        "Bank Account Number":=EmployeeRec."Bank Account Number";
                        "Bank Branch":=EmployeeRec."Bank Branch";
                        "Bank Branch Name":=EmployeeRec."Bank Branch Name";
                        "Bank Name":=EmployeeRec."Bank Name";
                        "Job Title":=EmployeeRec."Job Title";
                        "Directorate Code":=EmployeeRec."Directorate Code";
                        "Department Code":=EmployeeRec."Department Code";
                         Division:=EmployeeRec.Division;
                      END;
                        //Ushindi Changes
                      CustRec.RESET;
                      CustRec.SETRANGE("No.","No.");
                       IF CustRec.FIND('-') THEN
                         BEGIN
                           CustRec.CALCFIELDS("Balance (LCY)",Balance);
                           "Outstanding Amount":=CustRec."Balance (LCY)";
                           IF CustRec."Balance (LCY)">CustRec."Credit Limit (LCY)" THEN //David accountability of unsurrendered imprests
                             ERROR(Text001,"No.",CustRec."Balance (LCY)",CustRec.Balance-CustRec."Credit Limit (LCY)");
                         END;
                      END;
                  Type::Machine:
                    BEGIN
                    END;
                END;
                //Ushindi
                CALCFIELDS(Project);
                //Ushindi
                ProjectMembers.RESET;
                ProjectMembers.SETRANGE("No.","No.");
                ProjectMembers.SETRANGE("Imprest Memo No.","Imprest Memo No.");
                /*IF ProjectMembers.FINDSET THEN
                BEGIN
                ERROR('Employee Already Exists');
                END;*/
            end;
        }
        field(3; Name; Text[150])
        {
        }
        field(4; "Job Group"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup(Employee."Salary Scale" where("No." = field("No.")));
        }
        field(5; "Job Title"; Text[50])
        {
        }
        field(6; "Entitlement"; Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                //"Direct Unit Cost":=(Entitlement-"Transport Costs")/"Time Period";
            end;
        }
        field(7; "Outstanding Amount"; Decimal)
        {
            Editable = false;
        }
        field(8; "Tasks to Carry Out"; Text[150])
        {
        }
        field(9; "Expected Output"; Text[150])
        {
        }
        field(10; "Unit of Measure"; Code[20])
        {
            TableRelation = "Unit of Measure";
        }
        field(11; Delivery; Decimal)
        {
        }
        field(12; "Work Type"; Code[20])
        {
            TableRelation = "Work Type" where(Category = filter("Project Team" | Machines));

            trigger OnValidate()
            begin
                IF WTRec.GET("Work Type") THEN
                BEGIN
                  "Unit of Measure":=WTRec."Unit of Measure Code";
                  "G/L Account" := WTRec."G/L Account";
                END;

                ResourceCost.RESET;
                ResourceCost.SETRANGE("Work Type Code","Work Type");
                IF ResourceCost.FIND('-') THEN BEGIN
                  "Currency Code":=ResourceCost."Currency code";
                   VALIDATE("Currency Code");
                END;
            end;
        }
        field(13; "Time Period"; Decimal)
        {

            trigger OnValidate()
            begin
                IF "Work Type"<>'' THEN
                  BEGIN
                    IF ResourceRec.GET("No.") THEN;
                    IF ResourceRec."Resource Group No."<>'' THEN
                      BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::Resource,"No.","Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Entitlement":=(ResourceCost."Direct Unit Cost"*"Time Period");

                            Type::Machine:
                              //change by David
                             "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");

                              //Added the field consumption rate in the formula.
                           END;
                          END
                        ELSE
                        IF ResourceCost.GET(ResourceCost.Type::"Group(Resource)",ResourceRec."Resource Group No.","Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                            "Entitlement":=(ResourceCost."Direct Unit Cost"*"Time Period");

                            Type::Machine:
                             "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                            // "Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END;
                      END ELSE
                      BEGIN
                       IF ResourceCost.GET(ResourceCost.Type::Resource,"No.","Work Type") THEN
                         BEGIN
                          CASE Type OF
                            Type::Person:

                             "Entitlement":=(ResourceCost."Direct Unit Cost"*"Time Period")+"Transport Costs";
                            Type::Machine:
                                "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");
                               //"Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                            // "Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END
                       ELSE BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::All,'',"Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Entitlement":=(ResourceCost."Direct Unit Cost"*"Time Period");

                            Type::Machine:
                               "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");
                               //"Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                             //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END
                        ELSE
                          ERROR(Text000);
                       END;
                      END;
                  END;


                  "Direct Unit Cost":=ResourceCost."Direct Unit Cost";
                   VALIDATE("Total Entitlement");
                  //"Vote Item":="G/L Account";
            end;
        }
        field(14; Type; Option)
        {
            OptionCaption = 'Person,Machine';
            OptionMembers = Person,Machine;
        }
        field(15; "Last Maintenance Cost"; Decimal)
        {
        }
        field(16; "Expected Maintenance Cost"; Decimal)
        {
            Editable = false;
        }
        field(17; "Bank Name"; Text[100])
        {
        }
        field(18; "Bank Branch"; Code[100])
        {
        }
        field(19; "Bank Account Number"; Code[100])
        {
        }
        field(20; "Project Lead"; Boolean)
        {
        }
        field(21; "Project Lead Costs"; Decimal)
        {
            FieldClass = FlowField;
            CalcFormula = sum("Project Members"."Entitlement" where(Type = const(Machine)));
        }
        field(22; Posted; Boolean)
        {
        }
        field(23; Linked; Boolean)
        {
        }
        field(24; Project; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Memo".Project where("No." = field("Imprest Memo No.")));
        }
        field(25; "Task No."; Code[20])
        {
            TableRelation = "Job Task"."Job Task No." where("Job Task Type" = const(Posting), "Job No." = field(Project));

            trigger OnValidate()
            begin
                CALCFIELDS(Project);
                IF TaskRec.GET(Project,"Task No.") THEN;
                "Tasks to Carry Out":=TaskRec.Description;
                "Job Task Description":=TaskRec.Description;
            end;
        }
        field(26; "Expense Type"; Option)
        {
            OptionCaption = 'Fuel,Maintenance';
            OptionMembers = Fuel,Maintenance;
        }
        field(27; "Bank Branch Name"; Text[100])
        {
        }
        field(28; "Actual Time Period"; Integer)
        {

            trigger OnValidate()
            begin
                IF "Work Type"<>'' THEN
                  BEGIN
                    IF ResourceRec.GET("No.") THEN;
                    IF ResourceRec."Resource Group No."<>'' THEN
                      BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::Resource,"No.","Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Actual Spent":=ResourceCost."Direct Unit Cost"*"Actual Time Period";

                            Type::Machine:
                              //change by David
                             "Actual Maintanance Costs":=(ResourceCost."Direct Unit Cost"*"Actual Distance covered"/"Consumption Rate");

                              //Added the field consumption rate in the formula.
                           END;
                          END
                        ELSE
                        IF ResourceCost.GET(ResourceCost.Type::"Group(Resource)",ResourceRec."Resource Group No.","Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Actual Spent":=ResourceCost."Direct Unit Cost"*"Actual Time Period";

                            Type::Machine:
                             "Actual Maintanance Costs":=(ResourceCost."Direct Unit Cost"*"Actual Distance covered"/"Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                            // "Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END;
                      END ELSE
                      BEGIN
                       IF ResourceCost.GET(ResourceCost.Type::Resource,"No.","Work Type") THEN
                         BEGIN
                          CASE Type OF
                            Type::Person:
                             "Actual Spent":=ResourceCost."Direct Unit Cost"*"Actual Time Period";

                            Type::Machine:
                                "Actual Maintanance Costs":=(ResourceCost."Direct Unit Cost"*"Actual Distance covered"/"Consumption Rate");
                               //"Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                            // "Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END
                       ELSE BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::All,'',"Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Actual Spent":=ResourceCost."Direct Unit Cost"*"Actual Time Period";

                            Type::Machine:
                               "Actual Maintanance Costs":=(ResourceCost."Direct Unit Cost"*"Actual Distance covered"/"Consumption Rate");
                               //"Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                             //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END
                        ELSE
                          ERROR(Text000);
                       END;
                      END;
                  END;
            end;
        }
        field(29; "Actual Spent"; Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                IF "Work Type"<>'' THEN
                  BEGIN
                    IF ResourceRec.GET("No.") THEN;
                    IF ResourceRec."Resource Group No."<>'' THEN
                      BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::Resource,"No.","Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Entitlement":=ResourceCost."Direct Unit Cost"*"Time Period";

                            Type::Machine:
                              //change by David
                             "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");

                              //Added the field consumption rate in the formula.
                           END;
                          END
                        ELSE
                        IF ResourceCost.GET(ResourceCost.Type::"Group(Resource)",ResourceRec."Resource Group No.","Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Entitlement":=ResourceCost."Direct Unit Cost"*"Time Period";

                            Type::Machine:
                             "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                            // "Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END;
                      END ELSE
                      BEGIN
                       IF ResourceCost.GET(ResourceCost.Type::Resource,"No.","Work Type") THEN
                         BEGIN
                          CASE Type OF
                            Type::Person:
                             "Entitlement":=ResourceCost."Direct Unit Cost"*"Time Period";

                            Type::Machine:
                                "Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/"Consumption Rate");
                               //"Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                            // "Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END
                       ELSE BEGIN
                        IF ResourceCost.GET(ResourceCost.Type::All,'',"Work Type") THEN
                          BEGIN
                          CASE Type OF
                            Type::Person:
                             "Actual Spent":=ResourceCost."Direct Unit Cost"*"Actual Time Period";

                            Type::Machine:
                               "Actual Maintanance Costs":=(ResourceCost."Direct Unit Cost"*"Actual Distance covered"/"Consumption Rate");
                               //"Expected Maintenance Cost":=(ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate");
                              //Added the field consumption rate in the formula.
                              //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period"/ResourceCost."Consumption Rate";
                             //"Expected Maintenance Cost":=ResourceCost."Direct Unit Cost"*"Time Period";
                           END;
                          END
                        ELSE
                          ERROR(Text000);
                       END;
                      END;
                  END;
            end;
        }
        field(30; "Actual Delivery"; Decimal)
        {
        }
        field(31; Surrendered; Boolean)
        {
        }
        field(32; Status; Option)
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Imprest Memo".Status where("No." = field("Imprest Memo No.")));
            OptionCaption = 'Open,Pending Approval,Released,Rejected';
            OptionMembers = Open,"Pending Approval",Released,Rejected;
            Editable = true;
        }
        field(50020; "Vote Item"; Code[20])
        {
            TableRelation = "G/L Account"."No.";
            NotBlank = true;
            Editable = true;
        }
        field(50021; "Vote Amount"; Decimal)
        {
            Editable = false;
        }
        field(50022; "Actual to Date"; Decimal)
        {
            Editable = false;
        }
        field(50023; Commitments; Decimal)
        {
            Editable = false;
        }
        field(50024; "Vote Item Desc."; Text[200])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("G/L Account".Name where("No." = field("Vote Item")));
            Editable = false;
        }
        field(50025; "Available Funds"; Decimal)
        {
            Editable = false;
        }
        field(57000; "Job Task Description"; Text[50])
        {
            Caption = 'Job Task Description';
            Editable = false;
        }
        field(57001; "Consumption Rate"; Decimal)
        {
            FieldClass = Normal;
        }
        field(57002; "Direct Unit Cost"; Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                //"Direct Unit Cost":=(Entitlement-"Transport Costs")/"Time Period";
                VALIDATE("Currency Code");
            end;
        }
        field(57003; "Actual Maintanance Costs"; Decimal)
        {
        }
        field(57004; "Actual Distance covered"; Decimal)
        {
        }
        field(57005; "Approved days"; Integer)
        {
        }
        field(57006; "G/L Account"; Code[20])
        {
            FieldClass = FlowField;
            CalcFormula = lookup("Receipts and Payment Types1"."G/L Account" where(Code = field("Type of Expense"), "Appear on Imprest?" = filter(true)));
            TableRelation = "G/L Account";
            Editable = true;

            trigger OnValidate()
            begin
                //"Vote Item":="G/L Account";
            end;
        }
        field(57007; "Currency Code"; Code[20])
        {
            TableRelation = Currency;
        }
        field(57008; "Type of Expense"; Code[50])
        {
            TableRelation = "Receipts and Payment Types1" where("Appear on Imprest?" = filter(true));

            trigger OnValidate()
            begin
                tExpense.RESET;
                tExpense.SETRANGE(Code,"Type of Expense");
                IF tExpense.FINDSET THEN
                  BEGIN
                    "Vote Item":=tExpense."G/L Account";
                    gEntry.RESET;
                          actualAmount:=0;
                          cSetup.GET;
                          Bcommitments.RESET;
                          gEntry.SETRANGE("G/L Account No.",tExpense."G/L Account");
                          gEntry.SETFILTER(gEntry."Posting Date",'%1..%2',cSetup."Leave Posting Period[FROM]",cSetup."Leave Posting Period[TO]");
                           IF gEntry.FINDSET THEN
                             BEGIN
                               REPEAT
                               actualAmount:=actualAmount+ABS(gEntry.Amount);
                               UNTIL gEntry.NEXT=0;
                             END;

                             "Actual to Date":=actualAmount;

                             Bcommitments.SETRANGE("Account No.","Vote Item");
                             IF Bcommitments.FINDSET THEN
                               BEGIN
                              "Vote Amount":=Bcommitments."Budgeted Amount";
                              Bcommitments.CALCFIELDS("Commited Amount Imprest","Commited Amount Orders","Commited Amount PRN");
                              Commitments:=(Bcommitments."Commited Amount Imprest"+Bcommitments."Commited Amount Orders"+Bcommitments."Commited Amount PRN");
                              "Available Funds":="Vote Amount"-actualAmount-(Bcommitments."Commited Amount Imprest"+Bcommitments."Commited Amount Orders"+Bcommitments."Commited Amount PRN");
                              END;
                            END ;
            end;
        }
        field(57009; "Transport Costs"; Decimal)
        {

            trigger OnValidate()
            begin
                VALIDATE("Total Entitlement");
            end;
        }
        field(57010; "Total Entitlement"; Decimal)
        {
            Editable = false;

            trigger OnValidate()
            begin
                "Total Entitlement":="Entitlement"+"Transport Costs";
            end;
        }
        field(69022; "Currency Factor"; Integer)
        {
        }
        field(70014; "Department Code"; Code[30])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Department), "Direct Reports To" = field("Directorate Code"));
            DataClassification = ToBeClassified;
        }
        field(70018; "Directorate Code"; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const(Directorate));
            DataClassification = ToBeClassified;
        }
        field(70019; Division; Code[50])
        {
            TableRelation = "Responsibility Center" where("Operating Unit Type" = const("Division/Section"), "Direct Reports To" = field("Department Code"));
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Imprest Memo No.", "No.", "Work Type")
        {
            Clustered = true;
        }
    }

    var
        ProjectTeam: Record "Project Members";
        ImprestMemo: Record "Imprest Memo";
        ResourceRec: Record Resource;
        EmployeeRec: Record Employee;
        CustRec: Record Customer;
        WTRec: Record "Work Type";
        ResourceCost: Record "Resource Cost";
        Text000: Label 'Kindly setup resource costs';
        TaskRec: Record "Job Task";
        Text001: Label 'The staff No. %1 you selected has an outstanding imprest Amounting to Kshs.   %2 that is greater than the credit limit set for the staff by Ksh. %3. You can only have a team with balance less than the set Credit limit.';
        Localcurr: BigInteger;
        currency: Record Currency;
        tExpense: Record "Receipts and Payment Types1";
        fAsset: Record "Fixed Asset";
        Bcommitments: Record "Budget Commitment";
        cSetup: Record "Human Resources Setup";
        gEntry: Record "G/L Entry";
        actualAmount: Decimal;
        EmpLedgerEntry: Record "Employee Ledger Entry";
        TotalBal: Decimal;
        ProjectMembers: Record "Project Members";
}
