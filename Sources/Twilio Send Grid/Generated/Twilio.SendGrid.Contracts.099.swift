import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Contact: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func contact(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Contact { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contact {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactDetails3 { try await self.contract.v3.marketing.contacts.get(id: self.id) }
}
