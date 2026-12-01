page 56050 "Copyright Works Card"
{
    Caption = 'Copyright Works Card';
    SourceTable = "Service Item";
    PageType = Card;

    layout
    {
        area(Content)
        {
            group(Control1)
            {
                Caption = 'General';
                Editable = false;
                field("No."; "No.")
                {
                    ToolTip = 'Contains the number of the item.';
                    Importance = Promoted;

                    trigger OnAssistEdit()
                    begin
                        IF AssistEdit(xRec) THEN
                          CurrPage.UPDATE;
                    end;
                }
                field(Description; Description)
                {
                    ToolTip = 'Contains a description of this item.';
                    Importance = Promoted;
                }
                field(Type; Type)
                {
                }
                field("Company Reg No"; "Company Reg No")
                {
                }
                field("ID. No."; "ID. No.")
                {
                }
                field("P.I.N"; "P.I.N")
                {
                }
                field(Title; Title)
                {
                }
                field("Captured by"; "Captured by")
                {
                }
            }
            group(Control1903289601)
            {
                Caption = 'Customer';
                Editable = false;
                field("Customer No."; "Customer No.")
                {
                    ToolTip = 'Contains the number of the customer who owns this item.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        CALCFIELDS(Name,"Name 2",Address,"Address 2","Post Code",
                          City,Contact,"Phone No.",County,"Country/Region Code");
                        CustomerNoOnAfterValidate;
                    end;
                }
                field(Name; Name)
                {
                    DrillDown = false;
                    ToolTip = 'Contains the name of the customer who owns this item.';
                    Importance = Promoted;
                }
                field(Address; Address)
                {
                    DrillDown = false;
                    ToolTip = 'Contains the address of the customer who owns this item.';
                }
                field("Address 2"; "Address 2")
                {
                    DrillDown = false;
                    Caption = 'Address 2(County)';
                    ToolTip = 'Specifies an additional line of the address.';
                }
                field("Post Code"; "Post Code")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the postal code of the address.';
                }
                field(City; City)
                {
                    DrillDown = false;
                    ToolTip = 'Contains the city of the customer address.';
                }
                field(Contact; Contact)
                {
                    DrillDown = false;
                    ToolTip = 'Contains the name of the person you regularly contact when you do business with the customer who owns this item.';
                    Importance = Promoted;
                }
                field("Phone No."; "Phone No.")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the customer phone number.';
                }
                field("Location of Service Item"; "Location of Service Item")
                {
                    ToolTip = 'Contains the code of the location of this item.';
                    Importance = Promoted;
                }
            }
            group(Control87)
            {
                Caption = 'Agent Details';
                Editable = false;
                field("Agent First Name"; "Agent First Name")
                {
                }
                field("Agent Surname"; "Agent Surname")
                {
                }
                field("Agent Middle Name"; "Agent Middle Name")
                {
                }
                field("Agent Address"; "Agent Address")
                {
                }
                field("Agent Address 2"; "Agent Address 2")
                {
                }
                field("Agent City"; "Agent City")
                {
                }
                field("Agent Contact"; "Agent Contact")
                {
                }
                field("Agent Phone No."; "Agent Phone No.")
                {
                }
                field("Agent ID. No."; "Agent ID. No.")
                {
                }
                field("Agent P.I.N"; "Agent P.I.N")
                {
                }
            }
            group(Control69)
            {
                Caption = 'Authorship Details';
                Editable = false;
                field("Author First Name"; "Author First Name")
                {
                }
                field("Author Agent Surname"; "Author Agent Surname")
                {
                }
                field("Author Middle Name"; "Author Middle Name")
                {
                }
                field("Author Address"; "Author Address")
                {
                }
                field("Author Address 2"; "Author Address 2")
                {
                }
                field("Author City"; "Author City")
                {
                }
                field("Author Contact"; "Author Contact")
                {
                }
                field("Author Phone No."; "Author Phone No.")
                {
                }
                field("Author ID. No."; "Author ID. No.")
                {
                }
                field("Author P.I.N"; "Author P.I.N")
                {
                }
            }
            group(Control56)
            {
                Caption = 'Copyright Work Details';
                Editable = false;
                field("Copyright Title"; "Copyright Title")
                {
                }
                field("Copyright Work Category"; "Copyright Work Category")
                {
                }
                field("Copyright Work SubCategory"; "Copyright Work SubCategory")
                {
                }
                field("Copyright Category Description"; "Copyright Category Description")
                {
                }
                field("Copyright SubCategory Desc"; "Copyright SubCategory Desc")
                {
                }
                field("Date of Fixation/Reduction"; "Date of Fixation/Reduction")
                {
                }
                field(Language; Language)
                {
                }
                field("Copyright Work Abstract"; "Copyright Work Abstract")
                {
                }
            }
            group(Control41)
            {
                Caption = 'Production Details';
                Editable = false;
                field("Prod/Pub Name"; "Prod/Pub Name")
                {
                }
                field("Prod/Pub ID No/Company Reg No"; "Prod/Pub ID No/Company Reg No")
                {
                }
                field("Prod/Pub P.I.N"; "Prod/Pub P.I.N")
                {
                }
                field("Assignment/License Date"; "Assignment/License Date")
                {
                }
                field("1st Country of Production"; "1st Country of Production")
                {
                }
                field(ISBN; ISBN)
                {
                }
                field("Production Category"; "Production Category")
                {
                }
                field("Prod/Pub Phone No."; "Prod/Pub Phone No.")
                {
                }
                field("Prod/Pub Email"; "Prod/Pub Email")
                {
                }
            }
            group(Control15)
            {
                Caption = 'Payments';
                Editable = false;
                field("Payement Reference No"; "Payemnt Reference No")
                {
                }
                field("Receipt No"; "Receipt No")
                {
                }
                field("Receipt Amount"; "Receipt Amount")
                {
                }
            }
            group(Control1906801201)
            {
                Caption = 'Shipping';
                field("Ship-to Code"; "Ship-to Code")
                {
                    ToolTip = 'Contains the ship-to code for the customer who owns this item.';
                    Importance = Promoted;

                    trigger OnValidate()
                    begin
                        UpdateShipToCode;
                    end;
                }
                field("Ship-to Name"; "Ship-to Name")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the name at the address.';
                }
                field("Ship-to Address"; "Ship-to Address")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the address where this service item is located.';
                }
                field("Ship-to Address 2"; "Ship-to Address 2")
                {
                    DrillDown = false;
                    ToolTip = 'Contains an additional line of the address.';
                }
                field("Ship-to Post Code"; "Ship-to Post Code")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the postal code of the address.';
                    Importance = Promoted;
                }
                field("Ship-to City"; "Ship-to City")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the city of the address.';
                }
                field("Ship-to Contact"; "Ship-to Contact")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the name of a contact person for the address.';
                    Importance = Promoted;
                }
                field("Ship-to Phone No."; "Ship-to Phone No.")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the telephone number for the address.';
                }
            }
            group(Control1900776401)
            {
                Caption = 'Contract';
                field("Default Contract Cost"; "Default Contract Cost")
                {
                    ToolTip = 'Contains the default contract cost of a service item that later will be included in a service contract or contract quote.';
                }
                field("Default Contract Value"; "Default Contract Value")
                {
                    ToolTip = 'Contains the default contract value of an item that later will be included in a service contract or contract quote.';
                }
                field("Default Contract Discount %"; "Default Contract Discount %")
                {
                    ToolTip = 'Specifies a default contract discount percentage for an item, if this item will be part of a service contract.';
                }
                field("Service Contracts"; "Service Contracts")
                {
                    ToolTip = 'Specifies that this service item is associated with one or more service contracts/quotes.';
                }
            }
            group(Control1901061301)
            {
                Caption = 'Vendor';
                field("Vendor No."; "Vendor No.")
                {
                    ToolTip = 'Contains the number of the vendor for this item.';

                    trigger OnValidate()
                    begin
                        CALCFIELDS("Vendor Name");
                    end;
                }
                field("Vendor Name"; "Vendor Name")
                {
                    DrillDown = false;
                    ToolTip = 'Contains the vendor name for this item.';
                }
                field("Vendor Item No."; "Vendor Item No.")
                {
                    ToolTip = 'Contains the number assigned to this service item by its vendor.';
                }
                field("Vendor Item Name"; "Vendor Item Name")
                {
                    ToolTip = 'Contains the name assigned to this item by the vendor.';
                }
            }
            group(Control1906484701)
            {
                Caption = 'Detail';
                field("Sales Unit Cost"; "Sales Unit Cost")
                {
                    ToolTip = 'Contains the unit cost of this item when it was sold.';
                }
                field("Sales Unit Price"; "Sales Unit Price")
                {
                    ToolTip = 'Contains the unit price of this item when it was sold.';
                }
                field("Sales Date"; "Sales Date")
                {
                    ToolTip = 'Contains the date when this item was sold.';
                }
                field("Unit of Measure Code"; "Unit of Measure Code")
                {
                    ToolTip = 'Contains the code of the unit of measure used when this item was sold.';
                }
                field("Installation Date"; "Installation Date")
                {
                    ToolTip = 'Contains the date when this item was installed at the customer''s site.';
                }
            }
        }
        area(FactBoxes)
        {
            part(Control1900316107; "Customer Details FactBox")
            {
                SubPageLink = "No." = field("Customer No."), "Date Filter" = field("Date Filter");
                Visible = true;
            }
            systempart(Control1900383207; Links)
            {
                Visible = false;
            }
            systempart(Control1905767507; Notes)
            {
                Visible = true;
            }
        }
    }

    actions
    {
        area(Navigation)
        {
            group(Action105)
            {
                Caption = '&Service Item';
                Image = ServiceItem;
                separator(Action123)
                {
                }
                action(Action34)
                {
                    RunObject = page "Service Item Component List";
                    Caption = '&Components';
                    RunPageView = sorting(Active, "Parent Service Item No.", "Line No.");
                    RunPageLink = Active = const(true), "Parent Service Item No." = field("No.");
                    Promoted = true;
                    Image = Components;
                    PromotedCategory = Process;
                }
                action(Action129)
                {
                    RunObject = page "Default Dimensions";
                    ShortcutKey = 'Shift+Ctrl+D';
                    Caption = '&Dimensions';
                    RunPageLink = "Table ID" = const(5940), "No." = field("No.");
                    Image = Dimensions;
                }
                group(Action90)
                {
                    Caption = 'Statistics';
                    Image = Statistics;
                    action(Action39)
                    {
                        RunObject = page "Service Item Statistics";
                        ShortcutKey = 'F7';
                        Caption = 'Statistics';
                        RunPageLink = "No." = field("No.");
                        Promoted = true;
                        Image = Statistics;
                        PromotedCategory = Process;
                    }
                    action(Action52)
                    {
                        RunObject = page "Service Item Trendscape";
                        Caption = 'Tr&endscape';
                        RunPageLink = "No." = field("No.");
                        Image = Trendscape;
                    }
                }
                group(Action7)
                {
                    Caption = 'Troubleshooting';
                    Image = Troubleshoot;
                    action(Action42)
                    {
                        RunObject = page "Troubleshooting Setup";
                        Caption = 'Troubleshooting Setup';
                        RunPageLink = Type = const("Service Item"), "No." = field("No.");
                        Image = Troubleshoot;
                    }
                    action("<Page Troubleshooting>")
                    {
                        Caption = 'Troubleshooting';
                        Image = Troubleshoot;

                        trigger OnAction()
                        var
                            TroubleshootingHeader: Record "Troubleshooting Header";
                        begin
                            TroubleshootingHeader.ShowForServItem(Rec);
                        end;
                    }
                    separator(Action128)
                    {
                        Caption = '';
                    }
                }
                action(Action120)
                {
                    RunObject = page "Resource Skills";
                    Caption = 'Resource Skills';
                    RunPageLink = Type = const("Service Item"), "No." = field("No.");
                    Image = ResourceSkills;
                }
                action(Action121)
                {
                    Caption = 'S&killed Resources';
                    Image = ResourceSkills;

                    trigger OnAction()
                    begin
                        CLEAR(SkilledResourceList);
                        SkilledResourceList.Initialize(ResourceSkill.Type::"Service Item","No.",Description);
                        SkilledResourceList.RUNMODAL;
                    end;
                }
                action(Action18)
                {
                    RunObject = page "Service Comment Sheet";
                    Caption = 'Co&mments';
                    RunPageLink = "Table Name" = const("Service Item"), "Table Subtype" = const(0), "No." = field("No.");
                    Image = ViewComments;
                }
                separator(Action131)
                {
                    Caption = '';
                }
            }
            group(Action11)
            {
                Caption = 'Documents';
                Image = Documents;
                group(Action122)
                {
                    Caption = 'S&ervice Orders';
                    Image = Order;
                    action(Action125)
                    {
                        RunObject = page "Service Item Lines";
                        Caption = '&Item Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ItemLines;
                    }
                    action(Action134)
                    {
                        RunObject = page "Service Line List";
                        Caption = '&Service Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ServiceLines;
                    }
                }
                group(Action89)
                {
                    Caption = 'Service Shi&pments';
                    Image = Shipment;
                    action(Action117)
                    {
                        RunObject = page "Posted Shpt. Item Line List";
                        Caption = '&Item Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ItemLines;
                    }
                    action(Action113)
                    {
                        RunObject = page "Posted Serv. Shpt. Line List";
                        Caption = '&Service Lines';
                        RunPageView = sorting("Service Item No.");
                        RunPageLink = "Service Item No." = field("No.");
                        Image = ServiceLines;
                    }
                }
                action(Action36)
                {
                    RunObject = page "Serv. Contr. List (Serv. Item)";
                    Caption = 'Ser&vice Contracts';
                    RunPageView = sorting("Service Item No.", "Contract Status");
                    RunPageLink = "Service Item No." = field("No.");
                    Promoted = true;
                    Image = ServiceAgreement;
                    PromotedCategory = Process;
                }
                separator(Action126)
                {
                    Caption = '';
                }
            }
            group(Action13)
            {
                Caption = 'History';
                Image = History;
                action(Action38)
                {
                    RunObject = page "Service Item Log";
                    Caption = 'Service Item Lo&g';
                    RunPageLink = "Service Item No." = field("No.");
                    Image = Log;
                }
                action(Action40)
                {
                    RunObject = page "Service Ledger Entries";
                    ShortcutKey = 'Ctrl+F7';
                    Caption = 'Service Ledger E&ntries';
                    RunPageView = sorting("Service Item No. (Serviced)", "Entry Type", "Moved from Prepaid Acc.", Type, "Posting Date");
                    RunPageLink = "Service Item No. (Serviced)" = field("No."), "Service Order No." = field("Service Order Filter"), "Service Contract No." = field("Contract Filter"), "Posting Date" = field("Date Filter");
                    Image = ServiceLedger;
                }
                action(Action8)
                {
                    RunObject = page "Warranty Ledger Entries";
                    Caption = '&Warranty Ledger Entries';
                    RunPageView = sorting("Service Item No. (Serviced)", "Posting Date", "Document No.");
                    RunPageLink = "Service Item No. (Serviced)" = field("No.");
                    Image = WarrantyLedger;
                }
                separator(Action127)
                {
                    Caption = '';
                }
            }
        }
        area(Processing)
        {
            group(Action5)
            {
                Caption = 'New';
                Image = NewItem;
                action(Action1900294905)
                {
                    RunObject = page "Item Card";
                    Caption = 'New Item';
                    Promoted = true;
                    Image = NewItem;
                    PromotedCategory = New;
                    RunPageMode = Create;
                }
            }
        }
        area(Reporting)
        {
            action(Action1901712706)
            {
                RunObject = report "Service Item Line Labels";
                Caption = 'Service Line Item Label';
                Promoted = false;
                Image = Report;
                PromotedCategory = Report;
            }
            action("Copyright Certificate")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Certificate;

                trigger OnAction()
                begin
                    Rec.RESET;
                    Rec.SETRANGE(Rec."No.", "No.");
                    IF Rec.FINDSET THEN
                    REPORT.RUN(56231, TRUE, TRUE, Rec);
                end;
            }
            action("Email Certificate")
            {
                Promoted = true;
                PromotedIsBig = true;
                Image = Certificate;

                trigger OnAction()
                begin

                    //code to send email
                    smtpmailsetScenario.GetDefaultEmailAccount(SMTPMailSet);
                    objCustomer.RESET;
                    objCustomer.GET("Customer No.");
                    Notification1.Create(objCustomer."E-Mail", 'Copyright Works', 'Dear '+ objCustomer.Name + ',<BR><BR>'+
                                    ' Your copyright work ' +UPPERCASE("Copyright Title") + ' has been successfully processed.<BR>'+
                    Text0023+'<BR>'+'<BR>', TRUE);

                    Notification1.AppendToBody('<BR><BR>Kind Regards,'+
                    '<BR><BR>For any Information, Please Contact'+'<BR>Copyright Registration and Enforcement Department<BR>'+
                    CompInfo.Name+'<BR>'+
                    CompInfo.Address+'<BR>'+
                    CompInfo."Address 2"+'<BR>'+
                    CompInfo."Phone No."+'<BR>'+
                    CompInfo.City);
                    FileDirectory:= 'K:/DOCS/';
                    FileName:='Certificate_'+"Copyright Title"+'.pdf';
                    REPORT.SAVEASPDF(56231,FileDirectory+FileName,Rec);
                    EmailHelper.AddFileAttachment(Notification1, FileDirectory+FileName, FileName);
                    if not notification1Email.Send(Notification1, Enum::"Email Scenario"::Default) then
                        Error(GetLastErrorText());
                end;
            }
        }
    }

    var
        ResourceSkill: Record "Resource Skill";
        SkilledResourceList: Page "Skilled Resource List";
        FileDirectory: Text;
        FileName: Text;
        SMTPMailSet: Record "Email Account" temporary;
        smtpmailsetScenario: Codeunit "Email Scenario";
        ServiceItem: Record "Service Item";
        Service: Text;
        Notification1: Codeunit "Email Message";
        notification1Email: Codeunit Email;
        EmailHelper: Codeunit "Email Helper";
        objCustomer: Record Customer;
        CompInfo: Record "Company Information";
        Text0023: Label 'Please find attached, your copyright work certificate.';

    local procedure UpdateShipToCode()
    begin
        IF "Ship-to Code" = '' THEN BEGIN
          "Ship-to Name" := Name;
          "Ship-to Address" := Address;
          "Ship-to Address 2" := "Address 2";
          "Ship-to Post Code" := "Post Code";
          "Ship-to City" := City;
          "Ship-to Phone No." := "Phone No.";
          "Ship-to Contact" := Contact;
        END ELSE
          CALCFIELDS(
            "Ship-to Name","Ship-to Name 2","Ship-to Address","Ship-to Address 2","Ship-to Post Code","Ship-to City",
            "Ship-to County","Ship-to Country/Region Code","Ship-to Contact","Ship-to Phone No.");
    end;

    local procedure CustomerNoOnAfterValidate()
    begin
        IF "Customer No." <> xRec."Customer No." THEN
          UpdateShipToCode;
    end;

    trigger OnAfterGetRecord()
    begin
        UpdateShipToCode;
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        IF "Item No." = '' THEN
          IF GETFILTER("Item No.") <> '' THEN
            IF GETRANGEMIN("Item No.") = GETRANGEMAX("Item No.") THEN
              "Item No." := GETRANGEMIN("Item No.");

        IF "Customer No." = '' THEN
          IF GETFILTER("Customer No.") <> '' THEN
            IF GETRANGEMIN("Customer No.") = GETRANGEMAX("Customer No.") THEN
              "Customer No." := GETRANGEMIN("Customer No.");
    end;
}
