import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event {
    public struct Settings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event {
    public var settings: Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings {
    public func create(
        url: String,
        enabled: Bool? = nil,
        groupResubscribe: Bool? = nil,
        delivered: Bool? = nil,
        groupUnsubscribe: Bool? = nil,
        spamReport: Bool? = nil,
        bounce: Bool? = nil,
        deferred: Bool? = nil,
        unsubscribe: Bool? = nil,
        processed: Bool? = nil,
        open: Bool? = nil,
        click: Bool? = nil,
        dropped: Bool? = nil,
        friendlyName: String? = nil,
        oauthClientId: String? = nil,
        oauthClientSecret: String? = nil,
        oauthTokenUrl: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookUnsignedResponse {
        try await self.contract.v3.user.webhooks.event.settings.create(
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Create(
                url: url,
                enabled: enabled,
                groupResubscribe: groupResubscribe,
                delivered: delivered,
                groupUnsubscribe: groupUnsubscribe,
                spamReport: spamReport,
                bounce: bounce,
                deferred: deferred,
                unsubscribe: unsubscribe,
                processed: processed,
                open: open,
                click: click,
                dropped: dropped,
                friendlyName: friendlyName,
                oauthClientId: oauthClientId,
                oauthClientSecret: oauthClientSecret,
                oauthTokenUrl: oauthTokenUrl
            )
        )
    }
}
