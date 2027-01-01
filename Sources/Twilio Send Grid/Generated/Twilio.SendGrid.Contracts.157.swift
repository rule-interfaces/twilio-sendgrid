import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.MailSettings {
    public struct ForwardSpam: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public var forwardSpam: Twilio.SendGrid.Path.V3.MailSettings.ForwardSpam { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings.ForwardSpam {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsForwardSpam {
        try await self.contract.v3.mailSettings.forwardSpam.get(TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(email: String? = nil, enabled: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsForwardSpam {
        try await self.contract.v3.mailSettings.forwardSpam.update(
            TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.MailSettings.ForwardSpam.Request.Update(email: email, enabled: enabled)
        )
    }
}
