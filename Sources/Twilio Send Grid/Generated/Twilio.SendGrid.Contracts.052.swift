public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.Signed {
    public struct Item: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.Signed {
    public func callAsFunction(_ id: String) -> Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.Signed.Item { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.User.Webhooks.Event.Settings.Signed.Item {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Reply.Get {
        try await self.contract.v3.user.webhooks.event.settings.signed.get(id: self.id, TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(enabled: Bool, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Reply.Update {
        try await self.contract.v3.user.webhooks.event.settings.signed.update(
            id: self.id,
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Webhooks.Event.Settings.Signed.Request.Update(enabled: enabled)
        )
    }
}
