public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subusers.Stats {
    public struct Sums: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Subusers.Stats {
    public var sums: Twilio.SendGrid.Path.V3.Subusers.Stats.Sums { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Subusers.Stats.Sums {
    public func get(
        startDate: String,
        sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery.SortByDirection? = nil,
        endDate: String? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        aggregatedBy: String? = nil,
        sortByMetric: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.CategoryStats {
        try await self.contract.v3.subusers.stats.sums.get(
            TwilioSendGridContracts3.V3.Subusers.Stats.Sums.Request.GetQuery(
                startDate: startDate,
                sortByDirection: sortByDirection,
                endDate: endDate,
                limit: limit,
                offset: offset,
                aggregatedBy: aggregatedBy,
                sortByMetric: sortByMetric
            )
        )
    }
}
