pageextension 50101 "Sales Invoice Ext" extends "Sales Invoice"
{
    layout
    {
        addlast(General)
        {
            field("Rental No."; Rec."Rental No.")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}