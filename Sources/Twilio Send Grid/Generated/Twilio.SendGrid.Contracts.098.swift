public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Integration: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public func integration(_ id: String) -> Twilio.SendGrid.Path.V3.Marketing.Integration { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Integration {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Integration { try await self.contract.v3.marketing.integrations.get(id: self.id) }

    public func update(
        destination: String? = nil,
        filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Filters? = nil,
        properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update.Properties? = nil,
        label: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Integration {
        try await self.contract.v3.marketing.integrations.update(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Update(destination: destination, filters: filters, properties: properties, label: label)
        )
    }
}
