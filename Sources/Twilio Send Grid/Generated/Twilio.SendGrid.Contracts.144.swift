public import JSON
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.List {
    public struct Recipient: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let listId: Int64
        package let recipientId: String
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.List {
    public func recipient(_ recipientId: String) -> Twilio.SendGrid.Path.V3.Contactdb.List.Recipient { .init(contract: contract, listId: listId, recipientId: recipientId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.List.Recipient {
    public func add(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.contactdb.lists.recipients.add(
            listId: self.listId,
            recipientId: self.recipientId,
            TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.AddHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.contactdb.lists.recipients.delete(
            listId: self.listId,
            recipientId: self.recipientId,
            TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.DeleteHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
