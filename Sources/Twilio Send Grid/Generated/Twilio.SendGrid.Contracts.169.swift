public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_Send_Grid_Contracts_3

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
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        limit: Int64? = nil,
        afterKey: Int64? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply {
        try await self.contract.v3.engagementquality.subusers.scores.get(
            TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetQuery(date: date, limit: limit, afterKey: afterKey),
            TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders(onBehalfOf: onBehalfOf)
        ).body
    }

    public func getReply(
        date: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        limit: Int64? = nil,
        afterKey: Int64? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Reply.GetReply> {
        try await self.contract.v3.engagementquality.subusers.scores.get(
            TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetQuery(date: date, limit: limit, afterKey: afterKey),
            TwilioSendGridContracts3.V3.Engagementquality.Subusers.Scores.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
