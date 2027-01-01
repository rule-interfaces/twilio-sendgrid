public import Coder
public import IETF_RFC_3986
import Twilio_Send_Grid_Contracts_4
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
        enabled: Bool? = nil,
        htmlContent: String? = nil,
        landing: String? = nil,
        plainContent: String? = nil,
        replace: String? = nil,
        url: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubscriptionTrackingSettings {
        try await self.contract.v3.trackingSettings.subscription.update(
            TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Request.Update(
                enabled: enabled,
                htmlContent: htmlContent,
                landing: landing,
                plainContent: plainContent,
                replace: replace,
                url: url
            )
        )
    }
}
