public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var stats: Twilio.SendGrid.Path.V3.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Stats {
    public func list(
        startDate: String,
        aggregatedBy: TwilioSendGridContracts3.V3.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Stats.Reply.List] {
        try await self.contract.v3.stats.list(
            TwilioSendGridContracts3.V3.Stats.Request.ListQuery(startDate: startDate, aggregatedBy: aggregatedBy, endDate: endDate),
            TwilioSendGridContracts3.V3.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
