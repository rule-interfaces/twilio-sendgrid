public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Categories {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Categories {
    public var stats: Twilio.SendGrid.Path.V3.Categories.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Categories.Stats {
    public func list(
        startDate: String,
        categories: String,
        endDate: String? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery.AggregatedBy? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.CategoryStats] {
        try await self.contract.v3.categories.stats.list(
            TwilioSendGridContracts3.V3.Categories.Stats.Request.ListQuery(startDate: startDate, categories: categories, endDate: endDate, aggregatedBy: aggregatedBy),
            TwilioSendGridContracts3.V3.Categories.Stats.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
