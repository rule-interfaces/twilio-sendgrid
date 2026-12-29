public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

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
        _ query: TwilioSendGridContracts3.V3.Templates.Request.ListQuery,
        _ headers: TwilioSendGridContracts3.V3.Templates.Request.ListHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Templates.Reply.List {
        try await self.contract.v3.templates.list(query, headers)
    }

    public func create(
        _ headers: TwilioSendGridContracts3.V3.Templates.Request.CreateHeaders,
        _ request: TwilioSendGridContracts3.V3.Templates.Request.Create
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate {
        try await self.contract.v3.templates.create(headers, request)
    }
}
