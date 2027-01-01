import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.MailSettings {
    public struct Footer: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public var footer: Twilio.SendGrid.Path.V3.MailSettings.Footer { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings.Footer {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsFooter {
        try await self.contract.v3.mailSettings.footer.get(TwilioSendGridContracts3.V3.MailSettings.Footer.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        enabled: Bool? = nil,
        htmlContent: String? = nil,
        plainContent: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsFooter {
        try await self.contract.v3.mailSettings.footer.update(
            TwilioSendGridContracts3.V3.MailSettings.Footer.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.MailSettings.Footer.Request.Update(enabled: enabled, htmlContent: htmlContent, plainContent: plainContent)
        )
    }
}
