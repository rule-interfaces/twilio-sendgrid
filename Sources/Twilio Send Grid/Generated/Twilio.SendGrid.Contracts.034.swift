public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Validations {
    public struct Email: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Validations {
    public var email: Twilio.SendGrid.Path.V3.Validations.Email { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Validations.Email {
    public func create(email: String, source: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Validations.Email.Reply.Create {
        try await self.contract.v3.validations.email.create(TwilioSendGridContracts1.V3.Validations.Email.Request.Create(email: email, source: source))
    }
}
