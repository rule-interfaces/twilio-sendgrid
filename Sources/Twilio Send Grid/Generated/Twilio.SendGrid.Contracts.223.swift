public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct TrackingSettings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var trackingSettings: Twilio.SendGrid.Path.V3.TrackingSettings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Reply.Get {
        try await self.contract.v3.trackingSettings.get(TwilioSendGridContracts4.V3.TrackingSettings.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }
}
