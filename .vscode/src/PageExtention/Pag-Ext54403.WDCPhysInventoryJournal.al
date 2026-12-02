namespace Estuaire.Estuaire;

using Microsoft.Inventory.Counting.Journal;

pageextension 54403 "WDC Phys. Inventory Journal" extends "Phys. Inventory Journal"
{
    layout
    {
        addafter("Posting Date")
        {
            field("Line No."; Rec."Line No.")
            {
                editable = false;
                ApplicationArea = all;
            }
        }
        addafter(quantity)
        {
            field("Phys. Inventory"; Rec."Phys. Inventory")
            {
                ApplicationArea = all;
                editable = true;
            }
        }
    }
}
