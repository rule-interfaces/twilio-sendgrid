public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends {
    public struct Search: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends {
    public var search: Twilio.SendGrid.Path.V3.Marketing.Singlesends.Search { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Singlesends.Search {
    public func create(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        name: String? = nil,
        status: [TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create.Status]? = nil,
        categories: [String]? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Reply.Create {
        try await self.contract.v3.marketing.singlesends.search.create(
            TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.CreateQuery(pageSize: pageSize, pageToken: pageToken),
            TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create(name: name, status: status, categories: categories)
        )
    }
}
