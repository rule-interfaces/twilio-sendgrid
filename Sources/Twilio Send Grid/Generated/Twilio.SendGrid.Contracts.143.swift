public import JSON
public import Twilio_Send_Grid_Contracts_2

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
    public func list(page: Int64? = nil, pageSize: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Reply.List {
        try await self.contract.v3.contactdb.lists.recipients.list(
            listId: self.listId,
            TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListQuery(page: page, pageSize: pageSize),
            TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(_ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Recipients.Request.CreateHeaders, _ request: [String]) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.contactdb.lists.recipients.create(listId: self.listId, headers, request)
    }
}
