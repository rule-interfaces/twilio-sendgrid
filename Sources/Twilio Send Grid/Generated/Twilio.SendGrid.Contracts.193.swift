public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subusers {
    public struct Stats: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Subusers {
    public var stats: Twilio.SendGrid.Path.V3.Subusers.Stats { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Subusers.Stats {
    public func list(
        subusers: String,
        startDate: String,
        limit: Int64? = nil,
        offset: Int64? = nil,
        aggregatedBy: TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery.AggregatedBy? = nil,
        endDate: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.CategoryStats] {
        try await self.contract.v3.subusers.stats.list(
            TwilioSendGridContracts3.V3.Subusers.Stats.Request.ListQuery(subusers: subusers, startDate: startDate, limit: limit, offset: offset, aggregatedBy: aggregatedBy, endDate: endDate)
        )
    }
}
