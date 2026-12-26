tableextension 50102 "Sales Invoice Header Ext" extends "Sales Invoice Header"
{
    fields
    {
        field(50100; "Rental No."; Code[20])
        {
            Caption = 'Rental No.';
            TableRelation = Rental."No.";
        }
    }
}