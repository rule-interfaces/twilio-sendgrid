public import HTTP
public import HTTP_Router_Reply
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct List: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func list(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.List { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.List {
    public func get(contactSample: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Reply.Get {
        try await self.contract.v3.marketing.lists.get(id: self.id, TwilioSendGridContracts2.V3.Marketing.Lists.Request.GetQuery(contactSample: contactSample))
    }

    public func update(name: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.List {
        try await self.contract.v3.marketing.lists.update(id: self.id, TwilioSendGridContracts2.V3.Marketing.Lists.Request.Update(name: name))
    }

    public func delete(deleteContacts: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply {
        try await self.contract.v3.marketing.lists.delete(id: self.id, TwilioSendGridContracts2.V3.Marketing.Lists.Request.DeleteQuery(deleteContacts: deleteContacts)).body
    }

    public func deleteReply(
        deleteContacts: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioSendGridContracts2.V3.Marketing.Lists.Reply.DeleteReply> {
        try await self.contract.v3.marketing.lists.delete(id: self.id, TwilioSendGridContracts2.V3.Marketing.Lists.Request.DeleteQuery(deleteContacts: deleteContacts))
    }
}
