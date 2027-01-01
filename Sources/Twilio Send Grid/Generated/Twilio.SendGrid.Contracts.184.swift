public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Clients {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Clients {
    public var stats: Twilio.SendGrid.Path.V3.Clients.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Clients.Stats {
    public func list(
        startDate: String,
        endDate: String? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery.AggregatedBy? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Clients.Stats.Reply.ListQuery] {
        try await self.contract.v3.clients.stats.list(
            TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQuery(startDate: startDate, endDate: endDate, aggregatedBy: aggregatedBy),
            TwilioSendGridContracts3.V3.Clients.Stats.Request.ListQueryHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
