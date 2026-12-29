public import Coder
public import Email
import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct Bounce: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let email: Coder::Coder.Text<Email::Email.Address>
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public func bounce(_ email: Coder::Coder.Text<Email::Email.Address>) -> Twilio.SendGrid.Path.V3.Suppression.Bounce { .init(contract: contract, email: email) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Bounce {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.BounceResponse] {
        try await self.contract.v3.suppression.bounces.list(email: self.email, TwilioSendGridContracts3.V3.Suppression.Bounces.Request.ListEmailHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.bounces.delete(email: self.email, TwilioSendGridContracts3.V3.Suppression.Bounces.Request.DeleteEmailHeaders(onBehalfOf: onBehalfOf))
    }
}
