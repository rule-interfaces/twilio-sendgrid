public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Senders: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var senders: Twilio.SendGrid.Path.V3.Marketing.Senders { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Senders {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Senders.Reply.List {
        try await self.contract.v3.marketing.senders.list(TwilioSendGridContracts2.V3.Marketing.Senders.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        nickname: String,
        from: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.From,
        replyTo: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create.ReplyTo,
        address: String,
        city: String,
        country: String,
        address2: String? = nil,
        state: String? = nil,
        zip: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender {
        try await self.contract.v3.marketing.senders.create(
            TwilioSendGridContracts2.V3.Marketing.Senders.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create(
                nickname: nickname,
                from: from,
                replyTo: replyTo,
                address: address,
                city: city,
                country: country,
                address2: address2,
                state: state,
                zip: zip
            )
        )
    }
}
