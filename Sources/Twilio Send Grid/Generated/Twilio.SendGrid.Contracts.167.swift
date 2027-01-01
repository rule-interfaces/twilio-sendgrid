public import Coder
public import HTTP
public import HTTP_Router_Reply
public import IETF_RFC_3339
public import Twilio_Send_Grid_Contracts_3

extension Twilio.SendGrid.Path.V3.Engagementquality {
    public struct Scores: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Engagementquality {
    public var scores: Twilio.SendGrid.Path.V3.Engagementquality.Scores { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Engagementquality.Scores {
    public func get(
        from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Engagementquality.Scores.Reply.GetReply {
        try await self.contract.v3.engagementquality.scores.get(
            TwilioSendGridContracts3.V3.Engagementquality.Scores.Request.GetQuery(from: from, to: to),
            TwilioSendGridContracts3.V3.Engagementquality.Scores.Request.GetHeaders(onBehalfOf: onBehalfOf)
        ).body
    }

    public func getReply(
        from: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        to: Coder::Coder.Text<IETF.RFC.`3339`.FullDate>,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, TwilioSendGridContracts3.V3.Engagementquality.Scores.Reply.GetReply> {
        try await self.contract.v3.engagementquality.scores.get(
            TwilioSendGridContracts3.V3.Engagementquality.Scores.Request.GetQuery(from: from, to: to),
            TwilioSendGridContracts3.V3.Engagementquality.Scores.Request.GetHeaders(onBehalfOf: onBehalfOf)
        )
    }
}
