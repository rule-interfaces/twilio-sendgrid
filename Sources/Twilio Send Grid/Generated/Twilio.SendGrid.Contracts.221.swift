public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Teammates {
    public struct Token: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let token: String
    }
}

extension Twilio.SendGrid.Path.V3.Teammates {
    public func token(_ token: String) -> Twilio.SendGrid.Path.V3.Teammates.Token { .init(contract: contract, token: token) }
}

extension Twilio.SendGrid.Path.V3.Teammates.Token {
    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.teammates.pending.delete(token: self.token, TwilioSendGridContracts3.V3.Teammates.Pending.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func resend(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Teammates.Pending.Reply.Resend {
        try await self.contract.v3.teammates.pending.resend(token: self.token, TwilioSendGridContracts3.V3.Teammates.Pending.Request.ResendHeaders(onBehalfOf: onBehalfOf))
    }
}
