import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subuser.Credits {
    public struct Remaining: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3.Subuser.Credits {
    public var remaining: Twilio.SendGrid.Path.V3.Subuser.Credits.Remaining { .init(contract: contract, subuserName: subuserName) }
}

extension Twilio.SendGrid.Path.V3.Subuser.Credits.Remaining {
    public func update(allocationUpdate: Int64) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserCredits {
        try await self.contract.v3.subusers.credits.remaining.update(
            subuserName: self.subuserName,
            TwilioSendGridContracts3.V3.Subusers.Credits.Remaining.Request.Update(allocationUpdate: allocationUpdate)
        )
    }
}
