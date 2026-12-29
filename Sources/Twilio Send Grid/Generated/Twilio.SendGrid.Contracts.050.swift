public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings {
    public struct All: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings {
    public var all: Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.All { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.All {
    public func get(
        _ query: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetQuery,
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.All.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookAllResponse {
        try await self.contract.v3.user.webhooks.event.settings.all.get(query, headers)
    }
}
