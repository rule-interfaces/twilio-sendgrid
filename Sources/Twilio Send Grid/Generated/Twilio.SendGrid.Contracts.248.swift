import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Subuser: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func subuser(_ subuserName: String) -> Twilio.SendGrid.Path.V3.Subuser { .init(contract: contract, subuserName: subuserName) }
}

extension Twilio.SendGrid.Path.V3.Subuser {
    public func update(disabled: Bool? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.subusers.update(subuserName: self.subuserName, TwilioSendGridContracts3.V3.Subusers.Request.Update(disabled: disabled))
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.subusers.delete(subuserName: self.subuserName) }
}
