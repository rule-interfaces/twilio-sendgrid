public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Categories.Stats {
    public struct Sums: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Categories.Stats {
    public var sums: Twilio.SendGrid.Path.V3.Categories.Stats.Sums { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Categories.Stats.Sums {
    public func get(
        startDate: String,
        sortByMetric: String? = nil,
        sortByDirection: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.SortByDirection? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery.AggregatedBy? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.CategoryStats {
        try await self.contract.v3.categories.stats.sums.get(
            TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetQuery(
                startDate: startDate,
                sortByMetric: sortByMetric,
                sortByDirection: sortByDirection,
                endDate: endDate,
                limit: limit,
                offset: offset,
                aggregatedBy: aggregatedBy
            ),
            TwilioSendGridContracts3.V3.Categories.Stats.Sums.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
