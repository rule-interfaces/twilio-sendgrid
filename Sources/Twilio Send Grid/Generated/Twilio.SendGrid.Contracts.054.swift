import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event {
    public struct Setting: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event {
    public func setting(_ id: String) -> Twilio.SendGrid.Path.V3.User.Webhooks.Event.Setting { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Setting {
    public func get(include: String? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookNoDatesResponse {
        try await self.contract.v3.user.webhooks.event.settings.get(
            id: self.id,
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetQuery(include: include),
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func update(
        url: String,
        include: String? = nil,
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
        try await self.contract.v3.user.webhooks.event.settings.update(
            id: self.id,
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateQuery(include: include),
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Update(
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

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.user.webhooks.event.settings.delete(id: self.id, TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
