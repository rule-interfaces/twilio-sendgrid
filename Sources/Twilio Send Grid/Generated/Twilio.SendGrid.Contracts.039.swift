import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User.Settings {
    public struct EnforcedTls: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User.Settings {
    public var enforcedTls: Twilio.SendGrid.Path.V3.User.Settings.EnforcedTls { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Settings.EnforcedTls {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EnforcedTlsRequestResponse {
        try await self.contract.v3.user.settings.enforcedTls.get(TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        requireTls: Bool? = nil,
        requireValidCert: Bool? = nil,
        version: Double? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EnforcedTlsRequestResponse {
        try await self.contract.v3.user.settings.enforcedTls.update(
            TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Settings.EnforcedTls.Request.Update(requireTls: requireTls, requireValidCert: requireValidCert, version: version)
        )
    }
}
