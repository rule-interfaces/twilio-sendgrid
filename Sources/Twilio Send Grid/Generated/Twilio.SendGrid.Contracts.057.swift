public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public var stats: Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Stats {
    public func list(
        startDate: String,
        limit: String? = nil,
        offset: String? = nil,
        aggregatedBy: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Reply.List] {
        try await self.contract.v3.user.webhooks.parse.stats.list(
            TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListQuery(startDate: startDate, limit: limit, offset: offset, aggregatedBy: aggregatedBy, endDate: endDate),
            TwilioSendGridContracts1.V3.User.Webhooks.Parse.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
