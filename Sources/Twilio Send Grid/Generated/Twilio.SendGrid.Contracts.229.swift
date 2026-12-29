public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public struct Domains: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public var domains: Twilio.SendGrid.Path.V3.VerifiedSenders.Domains { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders.Domains {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Reply.Get { try await self.contract.v3.verifiedSenders.domains.get() }
}
