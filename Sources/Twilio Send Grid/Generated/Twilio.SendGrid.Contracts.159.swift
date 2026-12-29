public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Designs: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var designs: Twilio.SendGrid.Path.V3.Designs { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Designs {
    public func list(pageSize: Int64? = nil, pageToken: String? = nil, summary: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Designs.Reply.List {
        try await self.contract.v3.designs.list(TwilioSendGridContracts3.V3.Designs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, summary: summary))
    }

    public func create(
        htmlContent: String,
        name: String? = nil,
        editor: TwilioSendGridContracts3.V3.Designs.Request.Create.Editor? = nil,
        plainContent: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput {
        try await self.contract.v3.designs.create(TwilioSendGridContracts3.V3.Designs.Request.Create(htmlContent: htmlContent, name: name, editor: editor, plainContent: plainContent))
    }
}
