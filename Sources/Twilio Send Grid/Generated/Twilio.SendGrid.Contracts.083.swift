public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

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
        _ headers: TwilioSendGridContracts2.V3.Marketing.Senders.Request.CreateHeaders,
        _ request: TwilioSendGridContracts2.V3.Marketing.Senders.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Sender {
        try await self.contract.v3.marketing.senders.create(headers, request)
    }
}
