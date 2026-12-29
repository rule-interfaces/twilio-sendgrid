import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Logs: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var logs: Twilio.SendGrid.Path.V3.Logs { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Logs {
    public func search(query: String? = nil, limit: Int64? = nil, subusers: [String]? = nil) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.EmailLogsGetMessagesByFilterResponse {
        try await self.contract.v3.logs.search(TwilioSendGridContracts3.V3.Logs.Request.Search(query: query, limit: limit, subusers: subusers))
    }
}
