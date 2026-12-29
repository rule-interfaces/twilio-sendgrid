public import Form
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public struct Automations: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public var automations: Twilio.SendGrid.Path.V3.Marketing.Stats.Automations { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automations {
    public func list(
        automationIds: Twilio.SendGrid.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AutomationsResponse {
        try await self.contract.v3.marketing.stats.automations.list(
            TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Request.ListQuery(automationIds: automationIds, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
