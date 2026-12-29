public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.User {
    public struct Username: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var username: Twilio.SendGrid.Path.V3.User.Username { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Username {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Username.Reply.Get {
        try await self.contract.v3.user.username.get(TwilioSendGridContracts1.V3.User.Username.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func replace(
        _ headers: TwilioSendGridContracts1.V3.User.Username.Request.ReplaceHeaders,
        _ request: TwilioSendGridContracts1.V3.User.Username.Request.Replace
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Username.Reply.Replace {
        try await self.contract.v3.user.username.replace(headers, request)
    }
}
