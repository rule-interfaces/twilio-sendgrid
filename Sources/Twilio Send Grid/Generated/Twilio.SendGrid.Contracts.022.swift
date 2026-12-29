import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Links {
    public struct Subuser: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Links {
    public var subuser: Twilio.SendGrid.Path.V3.Whitelabel.Links.Subuser { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Links.Subuser {
    public func get(username: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.subuser.get(TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request.GetQuery(username: username))
    }

    public func delete(username: String) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.links.subuser.delete(TwilioSendGridContracts1.V3.Whitelabel.Links.Subuser.Request.DeleteQuery(username: username))
    }
}
