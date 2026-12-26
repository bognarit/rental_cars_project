tableextension 50101 "Sales Header Ext" extends "Sales Header"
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