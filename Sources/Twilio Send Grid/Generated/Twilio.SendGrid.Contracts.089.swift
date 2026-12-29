public import Form
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automations {
    public struct Export: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automations {
    public var export: Twilio.SendGrid.Path.V3.Marketing.Stats.Automations.Export { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Automations.Export {
    public func get(ids: Twilio.SendGrid.Joined<String>? = nil, timezone: String? = nil) async throws(Twilio.SendGrid.Failure) -> String {
        try await self.contract.v3.marketing.stats.automations.export.get(TwilioSendGridContracts2.V3.Marketing.Stats.Automations.Export.Request.GetQuery(ids: ids, timezone: timezone))
    }
}
