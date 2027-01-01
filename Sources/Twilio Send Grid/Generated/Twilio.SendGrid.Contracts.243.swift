public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct Sender: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let senderId: Int64
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func sender(_ senderId: Int64) -> Twilio.SendGrid.Path.V3.Sender { .init(contract: contract, senderId: senderId) }
}

extension Twilio.SendGrid.Path.V3.Sender {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId {
        try await self.contract.v3.senders.get(senderId: self.senderId, TwilioSendGridContracts3.V3.Senders.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        nickname: String? = nil,
        from: TwilioSendGridContracts3.V3.Senders.Request.Update.From? = nil,
        replyTo: TwilioSendGridContracts3.V3.Senders.Request.Update.ReplyTo? = nil,
        address: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        state: String? = nil,
        zip: String? = nil,
        country: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId {
        try await self.contract.v3.senders.update(
            senderId: self.senderId,
            TwilioSendGridContracts3.V3.Senders.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Senders.Request.Update(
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
        try await self.contract.v3.senders.delete(senderId: self.senderId, TwilioSendGridContracts3.V3.Senders.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func resendVerification(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.senders.resendVerification(senderId: self.senderId, TwilioSendGridContracts3.V3.Senders.Request.ResendVerificationHeaders(onBehalfOf: onBehalfOf))
    }
}
