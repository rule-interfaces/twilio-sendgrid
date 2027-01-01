public import Twilio_Send_Grid_Contracts_4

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

    public func update(enabled: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.TrackingSettings.Open.Reply.Update {
        try await self.contract.v3.trackingSettings.open.update(
            TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts4.V3.TrackingSettings.Open.Request.Update(enabled: enabled)
        )
    }
}
