public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Link: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: Int64
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public func link(_ id: Int64) -> Twilio.SendGrid.Path.V3.Whitelabel.Link { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Link {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.get(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Links.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(default: Bool? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.update(
            id: self.id,
            TwilioSendGridContracts1.V3.Whitelabel.Links.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.Whitelabel.Links.Request.Update(default: `default`)
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.links.delete(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Links.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func validate(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Whitelabel.Links.Reply.Validate {
        try await self.contract.v3.whitelabel.links.validate(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Links.Request.ValidateHeaders(onBehalfOf: onBehalfOf))
    }

    public func subuser(username: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.LinkBranding200 {
        try await self.contract.v3.whitelabel.links.subuserId(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Links.Request.SubuserId(username: username))
    }
}
