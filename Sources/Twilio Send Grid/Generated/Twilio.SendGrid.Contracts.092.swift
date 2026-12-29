public import Coder
public import Form
import Form_IETF_RFC_3339
public import Form_IETF_RFC_4122
public import IETF_RFC_3339
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public struct Automation: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public func automation(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Stats.Automation { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automation {
    public func get(
        groupBy: Twilio.SendGrid.Joined<String>? = nil,
        stepIds: Twilio.SendGrid.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        aggregatedBy: TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery.AggregatedBy? = nil,
        startDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        endDate: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>? = nil,
        timezone: String? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AutomationsResponse {
        try await self.contract.v3.marketing.stats.automations.get(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.GetQuery(
                groupBy: groupBy,
                stepIds: stepIds,
                aggregatedBy: aggregatedBy,
                startDate: startDate,
                endDate: endDate,
                timezone: timezone,
                pageSize: pageSize,
                pageToken: pageToken
            )
        )
    }
}
