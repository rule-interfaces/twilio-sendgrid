public import Twilio_Send_Grid_Contracts_1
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
    public func get(
        _ query: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetQuery,
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookNoDatesResponse {
        try await self.contract.v3.user.webhooks.event.settings.get(id: self.id, query, headers)
    }

    public func update(
        _ query: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateQuery,
        _ headers: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EventWebhookUnsignedResponse {
        try await self.contract.v3.user.webhooks.event.settings.update(id: self.id, query, headers, request)
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.user.webhooks.event.settings.delete(id: self.id, TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
