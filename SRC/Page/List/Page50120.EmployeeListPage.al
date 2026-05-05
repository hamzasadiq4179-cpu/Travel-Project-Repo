Page 50120 "Employee List Page"
{
    Caption = 'Employee List Page';
    PageType = List;
    SourceTable = "Employee Table";
    ApplicationArea = All;
    UsageCategory = Lists;
    CardPageId = "Employee Cardd";
    ModifyAllowed = false;
    DeleteAllowed = false;
    InsertAllowed = false;
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Groups)
            {
                Caption = 'Employee Details';

                field("Employee ID"; Rec."Employee ID")
                {
                    ToolTip = 'Unique identifier for the employee.';
                }
                field("First Name"; Rec."First Name")
                {
                    ToolTip = 'First name of the employee.';
                }
                field("Last Name"; Rec."Last Name")
                {
                    ToolTip = 'Last name of the employee.';
                }
                field("Email"; Rec."Email")
                {
                    ToolTip = 'Email address of the employee.';
                }
            }
        }
    }














}