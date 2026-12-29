import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subuser {
    public struct WebsiteAccess: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3.Subuser {
    public var websiteAccess: Twilio.SendGrid.Path.V3.Subuser.WebsiteAccess { .init(contract: contract, subuserName: subuserName) }
}

extension Twilio.SendGrid.Path.V3.Subuser.WebsiteAccess {
    public func update(disabled: Bool? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.subusers.websiteAccess.update(subuserName: self.subuserName, TwilioSendGridContracts3.V3.Subusers.WebsiteAccess.Request.Update(disabled: disabled))
    }
}
