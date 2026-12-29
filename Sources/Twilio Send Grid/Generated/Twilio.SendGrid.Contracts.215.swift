public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Suppression {
    public struct Block: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let email: Coder::Coder.Text<Email::Email.Address>
    }
}

extension Twilio.SendGrid.Path.V3.Suppression {
    public func block(_ email: Coder::Coder.Text<Email::Email.Address>) -> Twilio.SendGrid.Path.V3.Suppression.Block { .init(contract: contract, email: email) }
}

extension Twilio.SendGrid.Path.V3.Suppression.Block {
    public func list(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts3.V3.Suppression.Blocks.Reply.ListEmail] {
        try await self.contract.v3.suppression.blocks.list(email: self.email, TwilioSendGridContracts3.V3.Suppression.Blocks.Request.ListEmailHeaders(onBehalfOf: onBehalfOf))
    }

    public func delete(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.suppression.blocks.delete(email: self.email, TwilioSendGridContracts3.V3.Suppression.Blocks.Request.DeleteEmailHeaders(onBehalfOf: onBehalfOf))
    }
}
