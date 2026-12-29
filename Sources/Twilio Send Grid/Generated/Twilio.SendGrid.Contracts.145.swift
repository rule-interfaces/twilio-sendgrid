import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Recipient: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let recipientId: String
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public func recipient(_ recipientId: String) -> Twilio.SendGrid.Path.V3.Contactdb.Recipient { .init(contract: contract, recipientId: recipientId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipient {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbRecipient200 {
        try await self.contract.v3.contactdb.recipients.get(recipientId: self.recipientId, TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.contactdb.recipients.delete(recipientId: self.recipientId, TwilioSendGridContracts2.V3.Contactdb.Recipients.Request.DeleteRecipientIdHeaders(onBehalfOf: onBehalfOf))
    }
}
