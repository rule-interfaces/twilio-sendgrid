import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.AccessSettings {
    public struct Rule: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let ruleId: String
    }
}

extension Twilio.SendGrid.Path.V3.AccessSettings {
    public func rule(_ ruleId: String) -> Twilio.SendGrid.Path.V3.AccessSettings.Rule { .init(contract: contract, ruleId: ruleId) }
}

extension Twilio.SendGrid.Path.V3.AccessSettings.Rule {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.IpAccessManagement2xx {
        try await self.contract.v3.accessSettings.whitelist.get(ruleId: self.ruleId, TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.accessSettings.whitelist.delete(ruleId: self.ruleId, TwilioSendGridContracts2.V3.AccessSettings.Whitelist.Request.DeleteRuleIdHeaders(onBehalfOf: onBehalfOf))
    }
}
