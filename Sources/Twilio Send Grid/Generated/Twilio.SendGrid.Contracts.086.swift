public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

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
        _ query: TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.CreateQuery,
        _ request: TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Singlesends.Search.Reply.Create {
        try await self.contract.v3.marketing.singlesends.search.create(query, request)
    }
}
