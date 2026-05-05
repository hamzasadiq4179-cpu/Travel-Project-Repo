Page 50121 "Travel List Page"
{
    Caption = 'Travel List Page';
    PageType = List;
    SourceTable = "Travel Header";
    ApplicationArea = All;
    UsageCategory = Lists;
    // CardPageId = "Travel Document";
    // ModifyAllowed = false;
    // DeleteAllowed = false;
    // InsertAllowed = false;
    Editable = false;


    layout
    {
        area(Content)
        {
            repeater(TravelList)
            {
                field("Travel ID"; Rec."Travel ID")
                {
                    ToolTip = 'Unique identifier for the travel record.';
                    ApplicationArea = All;
                }
                field("Employee ID"; Rec."Employee ID")
                {
                    ToolTip = 'Identifier for the employee associated with the travel.';
                    ApplicationArea = All;
                }
                field("Employee Name"; Rec."Employee Name")
                {
                    ToolTip = 'Name of the employee associated with the travel.';
                    ApplicationArea = All;
                }
                field("Travel Purpose"; Rec."Travel Purpose")
                {
                    ToolTip = 'Purpose of the travel.';
                    ApplicationArea = All;
                }
                field("Destination City"; Rec."Destination City")
                {
                    ToolTip = 'City to which the employee is traveling.';
                    ApplicationArea = All;
                }
                field("Destination Country"; Rec."Destination Country")
                {
                    ToolTip = 'Country to which the employee is traveling.';
                    ApplicationArea = All;
                }
                field("Start Date"; Rec."Start Date")
                {
                    ToolTip = 'Start date of the travel.';
                    ApplicationArea = All;
                }
                field("End Date"; Rec."End Date")
                {
                    ToolTip = 'End date of the travel.';
                    ApplicationArea = All;
                }
                field("Total Expense"; Rec."Total Expense")
                {
                    ToolTip = 'Total expense amount for the travel.';
                    ApplicationArea = All;
                }
            }
        }
    }
    actions
    {
        area(processing)
        {
            action(NewTravel)
            {
                Caption = 'New';
                Image = New;
                ApplicationArea = All;

                trigger OnAction()
                begin
                    Page.Run(Page::"Travel Document");
                end;
            }
        }
    }
}