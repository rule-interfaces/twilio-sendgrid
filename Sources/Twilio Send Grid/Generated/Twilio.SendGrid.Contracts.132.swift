public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Contactdb {
    public struct Lists: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb {
    public var lists: Twilio.SendGrid.Path.V3.Contactdb.Lists { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Lists {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Lists.Reply.List {
        try await self.contract.v3.contactdb.lists.list(TwilioSendGridContracts2.V3.Contactdb.Lists.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(name: String, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ContactdbList2xx {
        try await self.contract.v3.contactdb.lists.create(
            TwilioSendGridContracts2.V3.Contactdb.Lists.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Contactdb.Lists.Request.Create(name: name)
        )
    }

    public func delete(_ headers: TwilioSendGridContracts2.V3.Contactdb.Lists.Request.DeleteHeaders, _ request: [Int64]) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.contactdb.lists.delete(headers, request)
    }
}
