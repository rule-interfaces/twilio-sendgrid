public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.Recipient {
    public struct Lists: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let recipientId: String
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipient {
    public var lists: Twilio.SendGrid.Path.V3.Contactdb.Recipient.Lists { .init(contract: contract, recipientId: recipientId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipient.Lists {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Reply.List {
        try await self.contract.v3.contactdb.recipients.lists.list(recipientId: self.recipientId, TwilioSendGridContracts2.V3.Contactdb.Recipients.Lists.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }
}
