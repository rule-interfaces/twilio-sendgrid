public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct FieldDefinitions: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var fieldDefinitions: Twilio.SendGrid.Path.V3.Marketing.FieldDefinitions { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.FieldDefinitions {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Get { try await self.contract.v3.marketing.fieldDefinitions.get() }

    public func create(
        name: String,
        fieldType: TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create.FieldType
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Reply.Create {
        try await self.contract.v3.marketing.fieldDefinitions.create(TwilioSendGridContracts2.V3.Marketing.FieldDefinitions.Request.Create(name: name, fieldType: fieldType))
    }
}
