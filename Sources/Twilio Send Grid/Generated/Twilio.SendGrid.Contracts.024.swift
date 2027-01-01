public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Domain: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public func domain(_ id: String) -> Twilio.SendGrid.Path.V3.Whitelabel.Domain { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Domain {
    public func validate(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Validate {
        try await self.contract.v3.whitelabel.domains.validate(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.ValidateHeaders(onBehalfOf: onBehalfOf))
    }

    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomain {
        try await self.contract.v3.whitelabel.domains.get(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(default: Bool? = nil, customSpf: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts1.V3.Whitelabel.Domains.Reply.Update] {
        try await self.contract.v3.whitelabel.domains.update(
            id: self.id,
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.Update(default: `default`, customSpf: customSpf)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.domains.delete(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func subuserAdd(username: String) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AuthenticatedDomainSpf {
        try await self.contract.v3.whitelabel.domains.subuserAdd(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Domains.Request.SubuserAdd(username: username))
    }
}
