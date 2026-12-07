namespace kodoo.UKBanking;

using Microsoft.Bank.DirectDebit;
using Microsoft.Bank.Payment;
using System.Xml;
using System.Utilities;

codeunit 70504 OutputValidator
{


    //"SEPA CT-Export File"
    [EventSubscriber(ObjectType::Codeunit, codeunit::"SEPA CT-Export File", OnBeforeBLOBExport, '', false, false)]
    local procedure SEPACTExportFile_OnBeforeBLOBExport(var TempBlob: Codeunit "Temp Blob"; CreditTransferRegister: Record "Credit Transfer Register"; UseComonDialog: Boolean; var FieldCreated: Boolean; var IsHandled: Boolean)
    begin
        this.ValidateAgainstXSD(TempBlob);
    end;


    procedure ValidateAgainstXSD(var TempBlob: Codeunit "Temp Blob")
    //procedure wibble();
    var
        XMLValidate: Codeunit "Xml Validation";
        NS: Text;
        XMLInStr, XSDInStr : InStream;
        XMLDoc: XmlDocument;
        DocEl: XmlElement;
    begin
        //XSDText := NavApp.GetResourceAsText('xsd/pain001.001.03.xsd', TextEncoding::UTF8);
        NavApp.GetResource('xsd/pain001.001.03.xsd', XSDInStr, TextEncoding::UTF8);

        TempBlob.CreateInStream(XMLInStr);
        XmlDocument.ReadFrom(XMLInStr, XMLDoc);
        XMLDoc.GetRoot(DocEl);

        NS := DocEl.NamespaceUri;


        if XMLValidate.TryValidateAgainstSchema(XMLInStr, XSDInStr, NS) then
            Message('it''s good')
        else
            Message('bad stuff');
    end;

}
