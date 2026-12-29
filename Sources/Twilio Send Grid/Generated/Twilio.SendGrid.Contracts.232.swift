public import Twilio_Send_Grid_Contracts_4
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public struct StepsCompleted: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders {
    public var stepsCompleted: Twilio.SendGrid.Path.V3.VerifiedSenders.StepsCompleted { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.VerifiedSenders.StepsCompleted {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts4.V3.VerifiedSenders.StepsCompleted.Reply.Get { try await self.contract.v3.verifiedSenders.stepsCompleted.get() }
}
