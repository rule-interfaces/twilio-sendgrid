public import JSON
public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Password: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var password: Twilio.SendGrid.Path.V3.User.Password { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Password {
    public func replace(
        _ headers: TwilioSendGridContracts1.V3.User.Password.Request.ReplaceHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Password.Request.Replace
    ) async throws(Twilio.SendGrid.Failure) -> JSON {
        try await self.contract.v3.user.password.replace(headers, request)
    }
}
