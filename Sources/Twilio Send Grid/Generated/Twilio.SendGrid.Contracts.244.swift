import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Log: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let sgMessageId: String
    }
}

extension Twilio.SendGrid.Path.V3 {
    public func log(_ sgMessageId: String) -> Twilio.SendGrid.Path.V3.Log { .init(contract: contract, sgMessageId: sgMessageId) }
}

extension Twilio.SendGrid.Path.V3.Log {
    public func get(subuser: String? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EmailLogsGetMessageByIdResponse {
        try await self.contract.v3.logs.get(sgMessageId: self.sgMessageId, TwilioSendGridContracts3.V3.Logs.Request.GetQuery(subuser: subuser))
    }
}
