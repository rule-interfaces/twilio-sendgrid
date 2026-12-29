public import Coder
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Design: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func design(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Twilio.SendGrid.Path.V3.Design { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Design {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput { try await self.contract.v3.designs.get(id: self.id) }

    public func duplicate(name: String? = nil, editor: TwilioSendGridContracts3.V3.Designs.Request.Duplicate.Editor? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput {
        try await self.contract.v3.designs.duplicate(id: self.id, TwilioSendGridContracts3.V3.Designs.Request.Duplicate(name: name, editor: editor))
    }

    public func update(
        name: String? = nil,
        htmlContent: String? = nil,
        plainContent: String? = nil,
        generatePlainContent: Bool? = nil,
        subject: String? = nil,
        categories: [String]? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput {
        try await self.contract.v3.designs.update(
            id: self.id,
            TwilioSendGridContracts3.V3.Designs.Request.Update(
                name: name,
                htmlContent: htmlContent,
                plainContent: plainContent,
                generatePlainContent: generatePlainContent,
                subject: subject,
                categories: categories
            )
        )
    }

    public func delete() async throws(Twilio.SendGrid.Failure) { try await self.contract.v3.designs.delete(id: self.id) }
}
