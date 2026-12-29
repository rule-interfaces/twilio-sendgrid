public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Contact {
    public struct Identifiers: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contact {
    public var identifiers: Twilio.SendGrid.Path.V3.Marketing.Contact.Identifiers { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Contact.Identifiers {
    public func delete(
        identifierType: TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete.IdentifierType,
        identifierValue: String
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Reply.Delete {
        try await self.contract.v3.marketing.contacts.identifiers.delete(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Contacts.Identifiers.Request.Delete(identifierType: identifierType, identifierValue: identifierValue)
        )
    }
}
