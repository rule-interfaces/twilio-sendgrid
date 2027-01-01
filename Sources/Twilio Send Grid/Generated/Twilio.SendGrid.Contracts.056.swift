public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public struct Settings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public var settings: Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Settings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Settings {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Reply.List {
        try await self.contract.v3.user.webhooks.parse.settings.list(TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        url: String? = nil,
        hostname: String? = nil,
        spamCheck: Bool? = nil,
        sendRaw: Bool? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting {
        try await self.contract.v3.user.webhooks.parse.settings.create(
            TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Create(url: url, hostname: hostname, spamCheck: spamCheck, sendRaw: sendRaw)
        )
    }
}
