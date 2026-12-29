public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Message: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let msgId: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func message(_ msgId: String) -> Twilio.SendGrid.Path.V3.Message { .init(contract: contract, msgId: msgId) }
}

extension Twilio.SendGrid.Path.V3.Message {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Reply.Get { try await self.contract.v3.messages.get(msgId: self.msgId) }
}
