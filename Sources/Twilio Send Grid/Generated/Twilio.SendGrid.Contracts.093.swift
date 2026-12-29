public import Coder
public import Form
public import Form_IETF_RFC_4122
public import IETF_RFC_9562
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automation {
    public struct Links: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automation {
    public var links: Twilio.SendGrid.Path.V3.Marketing.Stats.Automation.Links { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automation.Links {
    public func list(
        groupBy: Twilio.SendGrid.Joined<String>? = nil,
        stepIds: Twilio.SendGrid.Joined<Coder::Coder.Text<IETF.RFC.`9562`.UUID>>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AutmoationsLinkStatsResponse {
        try await self.contract.v3.marketing.stats.automations.links.list(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Links.Request.ListQuery(groupBy: groupBy, stepIds: stepIds, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
