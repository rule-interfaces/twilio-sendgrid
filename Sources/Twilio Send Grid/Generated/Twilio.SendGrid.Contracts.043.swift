public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Email: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var email: Twilio.SendGrid.Path.V3.User.Email { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Email {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Email.Reply.Get {
        try await self.contract.v3.user.email.get(TwilioSendGridContracts1.V3.User.Email.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func replace(
        _ headers: TwilioSendGridContracts1.V3.User.Email.Request.ReplaceHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Email.Request.Replace
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Email.Reply.Replace {
        try await self.contract.v3.user.email.replace(headers, request)
    }
}
