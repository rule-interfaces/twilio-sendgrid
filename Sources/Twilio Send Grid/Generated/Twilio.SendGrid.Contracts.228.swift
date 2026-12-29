public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct VerifiedSenders: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var verifiedSenders: Twilio.SendGrid.Path.V3.VerifiedSenders { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public func list(limit: Double? = nil, lastSeenId: Double? = nil, id: Int64? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.VerifiedSenders.Reply.List {
        try await self.contract.v3.verifiedSenders.list(TwilioSendGridContracts4.V3.VerifiedSenders.Request.ListQuery(limit: limit, lastSeenId: lastSeenId, id: id))
    }

    public func create(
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
        try await self.contract.v3.verifiedSenders.create(
            TwilioSendGridContracts4.V3.VerifiedSenders.Request.Create(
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
}
