public import JSON
public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct Senders: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var senders: Twilio.SendGrid.Path.V3.Senders { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Senders {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Senders.Reply.List {
        try await self.contract.v3.senders.list(TwilioSendGridContracts3.V3.Senders.Request.ListHeaders(onBehalfOf: onBehalfOf))
    }

    public func create(
        nickname: String,
        address: String,
        city: String,
        country: String,
        from: JSON? = nil,
        replyTo: JSON? = nil,
        address2: String? = nil,
        state: String? = nil,
        zip: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId {
        try await self.contract.v3.senders.create(
            TwilioSendGridContracts3.V3.Senders.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Senders.Request.Create(
                nickname: nickname,
                address: address,
                city: city,
                country: country,
                from: from,
                replyTo: replyTo,
                address2: address2,
                state: state,
                zip: zip
            )
        )
    }
}
