public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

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
        _ headers: TwilioSendGridContracts3.V3.Senders.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Senders.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SenderId {
        try await self.contract.v3.senders.create(headers, request)
    }
}
