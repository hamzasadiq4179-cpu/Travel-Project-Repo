Page 50124 "Employee Cardd"
{
    Caption = 'Employee Card';
    PageType = Card;
    SourceTable = "Employee Table";
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(Content)
        {
            group(EmployeeDetails)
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