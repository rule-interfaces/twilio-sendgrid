public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subuser.Stats {
    public struct Monthly: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3.Subuser.Stats {
    public var monthly: Twilio.SendGrid.Path.V3.Subuser.Stats.Monthly { .init(contract: contract, subuserName: subuserName) }
}

extension Twilio.SendGrid.Path.V3.Subuser.Stats.Monthly {
    public func get(
        date: String,
        sortByMetric: String? = nil,
        sortByDirection: TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery.SortByDirection? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserStats {
        try await self.contract.v3.subusers.stats.monthly.get(
            subuserName: self.subuserName,
            TwilioSendGridContracts3.V3.Subusers.Stats.Monthly.Request.GetSubuserNameQuery(date: date, sortByMetric: sortByMetric, sortByDirection: sortByDirection, limit: limit, offset: offset)
        )
    }
}
