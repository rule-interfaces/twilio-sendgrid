public import JSON
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.List {
    public struct Recipients: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let listId: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.List {
    public var recipients: Twilio.SendGrid.Path.V3.Contactdb.List.Recipients { .init(contract: contract, listId: listId) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.List.Recipients {
    public func list(
        _ query: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListQuery,
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Reply.List {
        try await self.contract.v3.contactdb.lists.recipients.list(listId: self.listId, query, headers)
    }

    public func create(_ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.CreateHeaders, _ request: [String]) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.contactdb.lists.recipients.create(listId: self.listId, headers, request)
    }
}
