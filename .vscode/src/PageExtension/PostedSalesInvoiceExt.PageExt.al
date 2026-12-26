pageextension 50102 "Posted Sales Invoice Ext" extends "Posted Sales Invoice"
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