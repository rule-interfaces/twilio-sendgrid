import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public struct Hostname: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let hostname: String
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse {
    public func hostname(_ hostname: String) -> Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Hostname { .init(contract: contract, hostname: hostname) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Parse.Hostname {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting {
        try await self.contract.v3.user.webhooks.parse.settings.get(hostname: self.hostname, TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        url: String? = nil,
        hostname: String? = nil,
        spamCheck: Bool? = nil,
        sendRaw: Bool? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting {
        try await self.contract.v3.user.webhooks.parse.settings.update(
            hostname: self.hostname,
            TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Update(url: url, hostname: hostname, spamCheck: spamCheck, sendRaw: sendRaw)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.user.webhooks.parse.settings.delete(hostname: self.hostname, TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
