import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public struct Export: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts {
    public func export(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Contacts.Export { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Export {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactExport { try await self.contract.v3.marketing.contacts.exports.get(id: self.id) }
}
