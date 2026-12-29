import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains {
    public struct Subuser: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains {
    public var subuser: Twilio.SendGrid.Path.V3.Whitelabel.Domains.Subuser { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domains.Subuser {
    public func get(username: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf {
        try await self.contract.v3.whitelabel.domains.subuser.get(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.GetQuery(username: username))
    }

    public func delete(username: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.domains.subuser.delete(TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.DeleteQuery(username: username))
    }
}
