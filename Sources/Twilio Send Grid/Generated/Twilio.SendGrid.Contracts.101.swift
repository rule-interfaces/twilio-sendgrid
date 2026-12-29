public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct CustomField: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let customFieldId: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func customField(_ customFieldId: String) -> Twilio.SendGrid.Path.V3.Marketing.CustomField { .init(contract: contract, customFieldId: customFieldId) }
}

extension Twilio.SendGrid.Path.V3.Marketing.CustomField {
    public func update(name: String) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Update {
        try await self.contract.v3.marketing.fieldDefinitions.update(customFieldId: self.customFieldId, TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Update(name: name))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.marketing.fieldDefinitions.delete(customFieldId: self.customFieldId) }
}
