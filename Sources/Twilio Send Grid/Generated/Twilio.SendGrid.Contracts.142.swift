public import JSON
public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct List: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let listId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public func list(_ listId: Int64) -> Twilio.SendGrid.Path.V3.Contactdb.List { .init(contract: contract, listId: listId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.List {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbList2xx {
        try await self.contract.v3.contactdb.lists.get(listId: self.listId, TwilioSendGridContracts2.V3.Contactdb.Lists.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(name: String, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Reply.Update {
        try await self.contract.v3.contactdb.lists.update(
            listId: self.listId,
            TwilioSendGridContracts2.V3.Contactdb.Lists.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Contactdb.Lists.Request.Update(name: name)
        )
    }

    public func delete(deleteContacts: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.contactdb.lists.delete(
            listId: self.listId,
            TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdQuery(deleteContacts: deleteContacts),
            TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteListIdHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
