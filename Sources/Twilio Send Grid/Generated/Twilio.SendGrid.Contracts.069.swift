public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Imports: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public var imports: Twilio.SendGrid.Path.V3.Marketing.Contacts.Imports { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Imports {
    public func create(fieldMappings: [String?], listIds: [String]? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Reply.Create {
        try await self.contract.v3.marketing.contacts.imports.create(TwilioSendGridContracts2.V3.Marketing.Contacts.Imports.Request.Create(fieldMappings: fieldMappings, listIds: listIds))
    }
}
