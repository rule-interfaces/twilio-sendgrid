public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public struct Click: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public var click: Twilio.SendGrid.Path.V3.TrackingSettings.Click { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings.Click {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ClickTracking {
        try await self.contract.v3.trackingSettings.click.get(TwilioSendGridContracts4.V3.TrackingSettings.Click.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts4.V3.TrackingSettings.Click.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts4.V3.TrackingSettings.Click.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ClickTracking {
        try await self.contract.v3.trackingSettings.click.update(headers, request)
    }
}
