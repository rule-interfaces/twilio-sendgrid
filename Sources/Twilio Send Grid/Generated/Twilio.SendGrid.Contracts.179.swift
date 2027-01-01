public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Browsers {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Browsers {
    public var stats: Twilio.SendGrid.Path.V3.Browsers.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Browsers.Stats {
    public func list(
        startDate: String,
        browsers: String? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Browsers.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Browsers.Stats.Reply.List] {
        try await self.contract.v3.browsers.stats.list(
            TwilioSendGridContracts3.V3.Browsers.Stats.Request.ListQuery(startDate: startDate, browsers: browsers, aggregatedBy: aggregatedBy, endDate: endDate),
            TwilioSendGridContracts3.V3.Browsers.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
