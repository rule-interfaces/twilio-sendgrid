import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.MailSettings {
    public struct ForwardBounce: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public var forwardBounce: Twilio.SendGrid.Path.V3.MailSettings.ForwardBounce { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings.ForwardBounce {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsForwardBounce {
        try await self.contract.v3.mailSettings.forwardBounce.get(TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(email: String? = nil, enabled: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsForwardBounce {
        try await self.contract.v3.mailSettings.forwardBounce.update(
            TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.MailSettings.ForwardBounce.Request.Update(email: email, enabled: enabled)
        )
    }
}
