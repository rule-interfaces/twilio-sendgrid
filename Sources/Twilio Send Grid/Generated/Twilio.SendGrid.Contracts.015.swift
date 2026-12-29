public import Coder
public import Email
import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Dns {
    public struct Email: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Dns {
    public var email: Twilio.SendGrid.Path.V3.Whitelabel.Dns.Email { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Dns.Email {
    public func create(linkId: Int64, domainId: Int64, email: Coder::Coder.Text<Email::Email.Address>, message: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.dns.email.create(TwilioSendGridContracts1.V3.Whitelabel.Dns.Email.Request.Create(linkId: linkId, domainId: domainId, email: email, message: message))
    }
}
