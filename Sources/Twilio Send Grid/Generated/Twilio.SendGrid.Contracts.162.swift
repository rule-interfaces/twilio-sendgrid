public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct PartnerSettings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var partnerSettings: Twilio.SendGrid.Path.V3.PartnerSettings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.PartnerSettings {
    public func get(
        _ query: TwilioSendGridContracts3.V3.PartnerSettings.Request.GetQuery,
        _ headers: TwilioSendGridContracts3.V3.PartnerSettings.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.PartnerSettings.Reply.Get {
        try await self.contract.v3.partnerSettings.get(query, headers)
    }
}
