public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public struct Search: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients {
    public var search: Twilio.SendGrid.Path.V3.Contactdb.Recipients.Search { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Contactdb.Recipients.Search {
    public func get(
        _ query: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetQuery,
        _ headers: TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Get {
        try await self.contract.v3.contactdb.recipients.search.get(query, headers)
    }

    public func create(
        listId: Int32,
        conditions: [Twilio.SendGrid.ContactdbSegmentsConditions]
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Reply.Create {
        try await self.contract.v3.contactdb.recipients.search.create(TwilioSendGridContracts2.V3.Contactdb.Recipients.Search.Request.Create(listId: listId, conditions: conditions))
    }
}
