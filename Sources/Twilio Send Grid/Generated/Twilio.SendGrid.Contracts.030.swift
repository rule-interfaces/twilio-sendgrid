public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Messages: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var messages: Twilio.SendGrid.Path.V3.Messages { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Messages {
    public func list(query: String, limit: Double? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Reply.List {
        try await self.contract.v3.messages.list(TwilioSendGridContracts1.V3.Messages.Request.ListQuery(query: query, limit: limit))
    }
}
