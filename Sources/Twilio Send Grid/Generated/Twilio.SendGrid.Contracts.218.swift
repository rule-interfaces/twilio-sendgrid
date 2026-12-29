public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct SpamReport: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let email: Coder::Coder.Text<Email::Email.Address>
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public func spamReport(_ email: Coder::Coder.Text<Email::Email.Address>) -> Twilio.SendGrid.Path.V3.Suppression.SpamReport { .init(contract: contract, email: email) }
}

extension Twilio.SendGrid.Path.V3.Suppression.SpamReport {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.SpamReports.Reply.ListEmail] {
        try await self.contract.v3.suppression.spamReports.list(email: self.email, TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.ListEmailHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.spamReports.delete(email: self.email, TwilioSendGridContracts3.V3.Suppression.SpamReports.Request.DeleteEmailHeaders(onBehalfOf: onBehalfOf))
    }
}
