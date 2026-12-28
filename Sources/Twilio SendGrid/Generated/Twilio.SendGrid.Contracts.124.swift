public import Twilio_SendGrid_Contracts_2
public import Twilio_SendGrid_Types

extension Twilio.SendGrid.Path.V3.Ips {
    public struct Remaining: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public var remaining: Twilio.SendGrid.Path.V3.Ips.Remaining { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Ips.Remaining {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Remaining.Reply.Get { try await self.contract.v3.ips.remaining.get() }
}
