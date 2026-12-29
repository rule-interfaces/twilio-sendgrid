import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Import: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public func `import`(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Contacts.Import { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Import {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactImport { try await self.contract.v3.marketing.contacts.imports.get(id: self.id) }
}
