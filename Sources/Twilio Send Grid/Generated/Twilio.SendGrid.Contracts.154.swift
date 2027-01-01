import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.MailSettings {
    public struct BouncePurge: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public var bouncePurge: Twilio.SendGrid.Path.V3.MailSettings.BouncePurge { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings.BouncePurge {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsBouncePurge {
        try await self.contract.v3.mailSettings.bouncePurge.get(TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        enabled: Bool? = nil,
        softBounces: Int64? = nil,
        hardBounces: Int64? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsBouncePurge {
        try await self.contract.v3.mailSettings.bouncePurge.update(
            TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.MailSettings.BouncePurge.Request.Update(enabled: enabled, softBounces: softBounces, hardBounces: hardBounces)
        )
    }
}
