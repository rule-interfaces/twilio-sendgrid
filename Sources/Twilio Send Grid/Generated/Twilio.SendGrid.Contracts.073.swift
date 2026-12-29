public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public struct IdentifierType: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let identifierType: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search {
    public func identifierType(_ identifierType: String) -> Twilio.SendGrid.Path.V3.Marketing.Contacts.Search.IdentifierType { .init(contract: contract, identifierType: identifierType) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contacts.Search.IdentifierType {
    public func get(identifiers: [String]) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Reply.Get {
        try await self.contract.v3.marketing.contacts.search.identifiers.get(
            identifierType: self.identifierType,
            TwilioSendGridContracts2.V3.Marketing.Contacts.Search.Identifiers.Request.Get(identifiers: identifiers)
        )
    }
}
