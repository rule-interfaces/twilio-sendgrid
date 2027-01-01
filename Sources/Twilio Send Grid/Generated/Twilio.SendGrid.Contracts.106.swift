public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Sender: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func sender(_ id: Int64) -> Twilio.SendGrid.Path.V3.Marketing.Sender { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Sender {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender {
        try await self.contract.v3.marketing.senders.get(id: self.id, TwilioSendGridContracts2.V3.Marketing.Senders.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        nickname: String? = nil,
        from: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.From? = nil,
        replyTo: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update.ReplyTo? = nil,
        address: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        state: String? = nil,
        zip: String? = nil,
        country: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender {
        try await self.contract.v3.marketing.senders.update(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Senders.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Marketing.Senders.Request.Update(
                nickname: nickname,
                from: from,
                replyTo: replyTo,
                address: address,
                address2: address2,
                city: city,
                state: state,
                zip: zip,
                country: country
            )
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.marketing.senders.delete(id: self.id, TwilioSendGridContracts2.V3.Marketing.Senders.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func resendVerification(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.marketing.senders.resendVerification(id: self.id, TwilioSendGridContracts2.V3.Marketing.Senders.Request.ResendVerificationHeaders(onBehalfOf: onBehalfOf))
    }
}
