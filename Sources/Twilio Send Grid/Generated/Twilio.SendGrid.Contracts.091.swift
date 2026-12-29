public import Form
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesends {
    public struct Export: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesends {
    public var export: Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesends.Export { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesends.Export {
    public func get(ids: Twilio.SendGrid.Joined<String>? = nil, timezone: String? = nil) async throws(Twilio.SendGrid.Failure) -> String {
        try await self.contract.v3.marketing.stats.singlesends.export.get(TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Export.Request.GetQuery(ids: ids, timezone: timezone))
    }
}
