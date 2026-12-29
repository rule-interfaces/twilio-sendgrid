public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.MailSettings {
    public struct AddressWhitelist: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.MailSettings {
    public var addressWhitelist: Twilio.SendGrid.Path.V3.MailSettings.AddressWhitelist { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.MailSettings.AddressWhitelist {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsAddressWhitelabel200 {
        try await self.contract.v3.mailSettings.addressWhitelist.get(TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        _ headers: TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts3.V3.MailSettings.AddressWhitelist.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.MailSettingsAddressWhitelabel200 {
        try await self.contract.v3.mailSettings.addressWhitelist.update(headers, request)
    }
}
