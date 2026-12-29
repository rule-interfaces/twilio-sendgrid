public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public struct Open: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public var open: Twilio.SendGrid.Path.V3.TrackingSettings.Open { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings.Open {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply.Get {
        try await self.contract.v3.trackingSettings.open.get(TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply.Update {
        try await self.contract.v3.trackingSettings.open.update(headers, request)
    }
}
