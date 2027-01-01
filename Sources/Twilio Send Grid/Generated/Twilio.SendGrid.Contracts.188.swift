public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Geo {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Geo {
    public var stats: Twilio.SendGrid.Path.V3.Geo.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Geo.Stats {
    public func list(
        startDate: String,
        country: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.Country? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Geo.Stats.Reply.List] {
        try await self.contract.v3.geo.stats.list(
            TwilioSendGridContracts3.V3.Geo.Stats.Request.ListQuery(startDate: startDate, country: country, aggregatedBy: aggregatedBy, endDate: endDate),
            TwilioSendGridContracts3.V3.Geo.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
