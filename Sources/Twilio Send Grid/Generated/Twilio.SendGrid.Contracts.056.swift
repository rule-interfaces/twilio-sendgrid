public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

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
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Webhooks.Parse.Settings.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ParseSetting {
        try await self.contract.v3.user.webhooks.parse.settings.create(headers, request)
    }
}
