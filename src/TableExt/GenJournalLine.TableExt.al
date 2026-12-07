namespace Kodoo.UKBanking;

using Microsoft.Finance.GeneralLedger.Journal;

tableextension 70505 "Gen. Journal Line" extends "Gen. Journal Line"
{
    fields
    {
        field(70500; "Charge Bearer"; Enum ChargeBearerType)
        {
            Caption = 'Charge Bearer';
            DataClassification = CustomerContent;
            ToolTip = 'ChargeBearerType1Code, SHAR, CRED or DEBT';
            AllowInCustomizations = AsReadWrite;
        }
    }
}
