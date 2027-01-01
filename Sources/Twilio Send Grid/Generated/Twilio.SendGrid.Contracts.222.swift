public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3 {
    public struct Templates: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var templates: Twilio.SendGrid.Path.V3.Templates { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Templates {
    public func list(
        pageSize: Double,
        generations: TwilioSendGridContracts3.V3.Templates.Request.ListQuery.Generations? = nil,
        pageToken: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Templates.Reply.List {
        try await self.contract.v3.templates.list(
            TwilioSendGridContracts3.V3.Templates.Request.ListQuery(pageSize: pageSize, generations: generations, pageToken: pageToken),
            TwilioSendGridContracts3.V3.Templates.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(
        name: String,
        generation: TwilioSendGridContracts3.V3.Templates.Request.Create.Generation? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate {
        try await self.contract.v3.templates.create(
            TwilioSendGridContracts3.V3.Templates.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Templates.Request.Create(name: name, generation: generation)
        )
    }
}
