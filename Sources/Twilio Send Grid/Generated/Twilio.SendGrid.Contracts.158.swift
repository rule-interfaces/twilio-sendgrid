public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.MailSettings {
    public struct Template: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public var template: Twilio.SendGrid.Path.V3.MailSettings.Template { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings.Template {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsTemplate200 {
        try await self.contract.v3.mailSettings.template.get(TwilioSendGridContracts3.V3.MailSettings.Template.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        enabled: Bool? = nil,
        htmlContent: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.MailSettings.Template.Reply.Update {
        try await self.contract.v3.mailSettings.template.update(
            TwilioSendGridContracts3.V3.MailSettings.Template.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.MailSettings.Template.Request.Update(enabled: enabled, htmlContent: htmlContent)
        )
    }
}
