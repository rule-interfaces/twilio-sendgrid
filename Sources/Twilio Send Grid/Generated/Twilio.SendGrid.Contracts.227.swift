public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public struct Subscription: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public var subscription: Twilio.SendGrid.Path.V3.TrackingSettings.Subscription { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings.Subscription {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubscriptionTrackingSettings {
        try await self.contract.v3.trackingSettings.subscription.get(TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubscriptionTrackingSettings {
        try await self.contract.v3.trackingSettings.subscription.update(headers, request)
    }
}
