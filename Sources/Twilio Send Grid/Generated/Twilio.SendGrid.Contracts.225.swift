import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public struct GoogleAnalytics: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings {
    public var googleAnalytics: Twilio.SendGrid.Path.V3.TrackingSettings.GoogleAnalytics { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.TrackingSettings.GoogleAnalytics {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GoogleAnalyticsSettings {
        try await self.contract.v3.trackingSettings.googleAnalytics.get(TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        enabled: Bool? = nil,
        utmCampaign: String? = nil,
        utmContent: String? = nil,
        utmMedium: String? = nil,
        utmSource: String? = nil,
        utmTerm: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.GoogleAnalyticsSettings {
        try await self.contract.v3.trackingSettings.googleAnalytics.update(
            TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Request.Update(
                enabled: enabled,
                utmCampaign: utmCampaign,
                utmContent: utmContent,
                utmMedium: utmMedium,
                utmSource: utmSource,
                utmTerm: utmTerm
            )
        )
    }
}
