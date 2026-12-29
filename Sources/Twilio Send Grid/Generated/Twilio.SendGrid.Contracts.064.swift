public import Form
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing {
    public struct Integrations: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Marketing {
    public var integrations: Twilio.SendGrid.Path.V3.Marketing.Integrations { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Integrations {
    public func list() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Marketing.Integrations.Reply.List { try await self.contract.v3.marketing.integrations.list() }

    public func create(
        filters: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Filters,
        properties: TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create.Properties,
        label: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Integration {
        try await self.contract.v3.marketing.integrations.create(TwilioSendGridContracts2.V3.Marketing.Integrations.Request.Create(filters: filters, properties: properties, label: label))
    }

    public func delete(ids: Twilio.SendGrid.Joined<String>) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.marketing.integrations.delete(TwilioSendGridContracts2.V3.Marketing.Integrations.Request.DeleteQuery(ids: ids))
    }
}
