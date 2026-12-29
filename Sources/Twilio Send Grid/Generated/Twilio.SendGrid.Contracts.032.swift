public import Coder
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Messages {
    public struct DownloadStep: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let downloadUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
    }
}

extension Twilio.SendGrid.Path.V3.Messages {
    public func download(_ downloadUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) -> Twilio.SendGrid.Path.V3.Messages.DownloadStep { .init(contract: contract, downloadUuid: downloadUuid) }
}

extension Twilio.SendGrid.Path.V3.Messages.DownloadStep {
    public func get() async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.Messages.Download.Reply.Get {
        try await self.contract.v3.messages.download.get(downloadUuid: self.downloadUuid)
    }
}
