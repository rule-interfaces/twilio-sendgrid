public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Template: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let templateId: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func template(_ templateId: String) -> Twilio.SendGrid.Path.V3.Template { .init(contract: contract, templateId: templateId) }
}

extension Twilio.SendGrid.Path.V3.Template {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate {
        try await self.contract.v3.templates.get(templateId: self.templateId, TwilioSendGridContracts3.V3.Templates.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func duplicate(
        _ headers: TwilioSendGridContracts3.V3.Templates.Request.DuplicateHeaders,
        _ request: TwilioSendGridContracts3.V3.Templates.Request.Duplicate
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate {
        try await self.contract.v3.templates.duplicate(templateId: self.templateId, headers, request)
    }

    public func update(
        _ headers: TwilioSendGridContracts3.V3.Templates.Request.UpdateHeaders,
        _ request: TwilioSendGridContracts3.V3.Templates.Request.Update
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplate {
        try await self.contract.v3.templates.update(templateId: self.templateId, headers, request)
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.templates.delete(templateId: self.templateId, TwilioSendGridContracts3.V3.Templates.Request.DeleteHeaders(onBehalfOf: onBehalfOf))
    }
}
