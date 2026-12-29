import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.VerifiedSenders.Resend {
    public struct Item: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders.Resend {
    public func callAsFunction(_ id: String) -> Twilio.SendGrid.Path.V3.VerifiedSenders.Resend.Item { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders.Resend.Item {
    public func send() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.verifiedSenders.resend.send(id: self.id) }
}
