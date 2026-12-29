public import Coder
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Designs {
    public struct PreBuilt: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Twilio.SendGrid.Path.V3.Designs {
    public func preBuilt(_ id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Twilio.SendGrid.Path.V3.Designs.PreBuilt { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Designs.PreBuilt {
    public func get() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput { try await self.contract.v3.designs.preBuilts.get(id: self.id) }

    public func duplicate(
        name: String? = nil,
        editor: TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate.Editor? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.DesignOutput {
        try await self.contract.v3.designs.preBuilts.duplicate(id: self.id, TwilioSendGridContracts3.V3.Designs.PreBuilts.Request.Duplicate(name: name, editor: editor))
    }
}
