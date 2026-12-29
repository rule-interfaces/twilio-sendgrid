public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public struct Ip: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Whitelabel {
    public func ip(_ id: String) -> Twilio.SendGrid.Path.V3.Whitelabel.Ip { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Whitelabel.Ip {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.ReverseDns {
        try await self.contract.v3.whitelabel.ips.get(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.whitelabel.ips.delete(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }

    public func validate(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Whitelabel.Ips.Reply.Validate {
        try await self.contract.v3.whitelabel.ips.validate(id: self.id, TwilioSendGridContracts1.V3.Whitelabel.Ips.Request.ValidateHeaders(onBehalfOf: onBehalfOf))
    }
}
