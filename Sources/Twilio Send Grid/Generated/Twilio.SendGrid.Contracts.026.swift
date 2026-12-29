import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public struct Subuser: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public var subuser: Twilio.SendGrid.Path.V3.Whitelabel.Domain.Subuser { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain.Subuser {
    public func create(username: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf {
        try await self.contract.v3.whitelabel.domains.subuser.create(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.Create(username: username))
    }

    public func delete(username: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.domains.subuser.delete(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Domains.Subuser.Request.DeleteIdQuery(username: username))
    }
}
