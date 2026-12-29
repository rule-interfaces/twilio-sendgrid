public import HTTP
public import HTTP_Router_Reply
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Engagementquality.Subusers {
    public struct Scores: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Engagementquality.Subusers {
    public var scores: Twilio.SendGrid.Path.V3.Engagementquality.Subusers.Scores { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Engagementquality.Subusers.Scores {
    public func get(
        _ query: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetQuery,
        _ headers: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply {
        try await self.contract.v3.engagementquality.subusers.scores.get(query, headers).body
    }

    public func getReply(
        _ query: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetQuery,
        _ headers: TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders
    ) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply> {
        try await self.contract.v3.engagementquality.subusers.scores.get(query, headers)
    }
}
