public import Coder
import Form_IETF_RFC_3339
public import IETF_RFC_3339
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public struct Singlesend: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public func singlesend(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesend { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesend {
    public func get(
        aggregatedBy: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.AggregatedBy? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        timezone: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        groupBy: Twilio.SendGrid.Joined<TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery.GroupBy>? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendsResponse {
        try await self.contract.v3.marketing.stats.singlesends.get(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.GetQuery(
                aggregatedBy: aggregatedBy,
                startDate: startDate,
                endDate: endDate,
                timezone: timezone,
                pageSize: pageSize,
                pageToken: pageToken,
                groupBy: groupBy
            )
        )
    }
}
