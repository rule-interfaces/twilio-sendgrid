import Twilio_SendGrid_Contracts_4
public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public struct Token: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let token: String
    }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public func token(_ token: String) -> Twilio.SendGrid.Path.V3.VerifiedSenders.Token { .init(contract: contract, token: token) }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders.Token {
    public func get() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.verifiedSenders.verify.get(token: self.token) }
}
