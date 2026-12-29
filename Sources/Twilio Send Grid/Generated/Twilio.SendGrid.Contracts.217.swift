import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct InvalidEmail: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let email: String
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public func invalidEmail(_ email: String) -> Twilio.SendGrid.Path.V3.Suppression.InvalidEmail { .init(contract: contract, email: email) }
}

extension Twilio.SendGrid.Path.V3.Suppression.InvalidEmail {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.InvalidEmail] {
        try await self.contract.v3.suppression.invalidEmails.list(email: self.email, TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.ListEmailHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.invalidEmails.delete(email: self.email, TwilioSendGridContracts3.V3.Suppression.InvalidEmails.Request.DeleteEmailHeaders(onBehalfOf: onBehalfOf))
    }
}
