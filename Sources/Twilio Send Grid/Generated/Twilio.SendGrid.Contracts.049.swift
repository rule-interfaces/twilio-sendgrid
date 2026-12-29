public import Twilio_Send_Grid_Contracts_1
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
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.CreateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookUnsignedResponse {
        try await self.contract.v3.user.webhooks.event.settings.create(headers, request)
    }
}
