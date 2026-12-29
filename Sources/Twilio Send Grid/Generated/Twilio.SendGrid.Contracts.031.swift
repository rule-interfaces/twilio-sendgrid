public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Messages {
    public struct Download: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Messages {
    public var download: Twilio.SendGrid.Path.V3.Messages.Download { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Messages.Download {
    public func create(query: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Download.Reply.Create {
        try await self.contract.v3.messages.download.create(TwilioSendGridContracts1.V3.Messages.Download.Request.CreateQuery(query: query))
    }
}
