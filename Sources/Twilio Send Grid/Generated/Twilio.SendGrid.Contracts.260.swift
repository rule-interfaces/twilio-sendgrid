public import Coder
public import Email
import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct VerifiedSender: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func verifiedSender(_ id: String) -> Twilio.SendGrid.Path.V3.VerifiedSender { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.VerifiedSender {
    public func update(
        nickname: String,
        fromEmail: Coder::Coder.Text<Email::Email.Address>,
        replyTo: Coder::Coder.Text<Email::Email.Address>,
        fromName: String? = nil,
        replyToName: String? = nil,
        address: String? = nil,
        address2: String? = nil,
        state: String? = nil,
        city: String? = nil,
        zip: String? = nil,
        country: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.VerifiedSenderResponse {
        try await self.contract.v3.verifiedSenders.update(
            id: self.id,
            TwilioSendGridContracts4.V3.VerifiedSenders.Request.Update(
                nickname: nickname,
                fromEmail: fromEmail,
                replyTo: replyTo,
                fromName: fromName,
                replyToName: replyToName,
                address: address,
                address2: address2,
                state: state,
                city: city,
                zip: zip,
                country: country
            )
        )
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.verifiedSenders.delete(id: self.id) }
}
