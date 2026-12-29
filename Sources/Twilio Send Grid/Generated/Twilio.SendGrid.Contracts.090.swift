public import Form
import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public struct Singlesends: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats {
    public var singlesends: Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesends { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesends {
    public func list(
        singlesendIds: Twilio.SendGrid.Joined<String>? = nil,
        pageSize: Int64? = nil,
        pageToken: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendsResponse {
        try await self.contract.v3.marketing.stats.singlesends.list(
            TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Request.ListQuery(singlesendIds: singlesendIds, pageSize: pageSize, pageToken: pageToken)
        )
    }
}
