public import Coder
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Template {
    public struct Version: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let templateId: String
        package let versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Twilio.SendGrid.Path.V3.Template {
    public func version(_ versionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Twilio.SendGrid.Path.V3.Template.Version { .init(contract: contract, templateId: templateId, versionId: versionId) }
}

extension Twilio.SendGrid.Path.V3.Template.Version {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput {
        try await self.contract.v3.templates.versions.get(
            templateId: self.templateId,
            versionId: self.versionId,
            TwilioSendGridContracts3.V3.Templates.Versions.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func update(
        name: String,
        subject: String,
        active: Int64? = nil,
        htmlContent: String? = nil,
        plainContent: String? = nil,
        generatePlainContent: Bool? = nil,
        editor: TwilioSendGridContracts3.V3.Templates.Versions.Request.Update.Editor? = nil,
        testData: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput {
        try await self.contract.v3.templates.versions.update(
            templateId: self.templateId,
            versionId: self.versionId,
            TwilioSendGridContracts3.V3.Templates.Versions.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts3.V3.Templates.Versions.Request.Update(
                name: name,
                subject: subject,
                active: active,
                htmlContent: htmlContent,
                plainContent: plainContent,
                generatePlainContent: generatePlainContent,
                editor: editor,
                testData: testData
            )
        )
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.templates.versions.delete(
            templateId: self.templateId,
            versionId: self.versionId,
            TwilioSendGridContracts3.V3.Templates.Versions.Request.DeleteHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func activate(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.TransactionalTemplateVersionOutput {
        try await self.contract.v3.templates.versions.activate(
            templateId: self.templateId,
            versionId: self.versionId,
            TwilioSendGridContracts3.V3.Templates.Versions.Request.ActivateHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
