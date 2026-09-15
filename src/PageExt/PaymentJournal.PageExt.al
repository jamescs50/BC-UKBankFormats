namespace Kodoo.BCUKBankFormats;

using Microsoft.Finance.GeneralLedger.Journal;

pageextension 70504 "Payment Journal" extends "Payment Journal"
{
    layout
    {
        addafter("Recipient Bank Account")
        {
            field("Charge Bearer"; Rec."Charge Bearer")
            {
                ApplicationArea = All;
                Visible = false;
            }
        }
    }
}
