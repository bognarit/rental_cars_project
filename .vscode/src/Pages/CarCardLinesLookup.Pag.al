page 50124 "Car Card Lines Lookup"
{
    ApplicationArea = All;
    Caption = 'Car Card Lines Lookup';
    Editable = false;
    PageType = List;
    SourceTable = "Car Card Lines";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("No."; Rec."No.")
                {
                    ApplicationArea = All;
                }
                field("Registration No."; Rec."Registration No.")
                {
                    ApplicationArea = All;
                }
                field("Car Status"; Rec."Car Status")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}