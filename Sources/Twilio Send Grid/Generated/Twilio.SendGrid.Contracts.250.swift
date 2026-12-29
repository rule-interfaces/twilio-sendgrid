public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subuser {
    public struct Credits: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3.Subuser {
    public var credits: Twilio.SendGrid.Path.V3.Subuser.Credits { .init(contract: contract, subuserName: subuserName) }
}

extension Twilio.SendGrid.Path.V3.Subuser.Credits {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserCredits { try await self.contract.v3.subusers.credits.get(subuserName: self.subuserName) }

    public func replace(
        type: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.TypeValue,
        resetFrequency: TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace.ResetFrequency? = nil,
        total: Int64? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserCredits {
        try await self.contract.v3.subusers.credits.replace(
            subuserName: self.subuserName,
            TwilioSendGridContracts3.V3.Subusers.Credits.Request.Replace(type: type, resetFrequency: resetFrequency, total: total)
        )
    }
}
