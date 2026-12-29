public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subusers.Stats {
    public struct Monthly: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Subusers.Stats {
    public var monthly: Twilio.SendGrid.Path.V3.Subusers.Stats.Monthly { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Subusers.Stats.Monthly {
    public func get(
        date: String,
        subuser: String? = nil,
        sortByMetric: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByMetric? = nil,
        sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery.SortByDirection? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserStats {
        try await self.contract.v3.subusers.stats.monthly.get(
            TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetQuery(
                date: date,
                subuser: subuser,
                sortByMetric: sortByMetric,
                sortByDirection: sortByDirection,
                limit: limit,
                offset: offset
            )
        )
    }
}
