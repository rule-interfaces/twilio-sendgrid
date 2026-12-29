public import Coder
import Form_IETF_RFC_4122
public import IETF_RFC_9562
public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesend {
    public struct Links: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let id: String
    }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesend {
    public var links: Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesend.Links { .init(contract: contract, id: id) }
}

extension Twilio.SendGrid.Path.V3.Marketing.Stats.Singlesend.Links {
    public func list(
        pageSize: Int64? = nil,
        pageToken: String? = nil,
        groupBy: Twilio.SendGrid.Joined<TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.GroupBy>? = nil,
        abVariationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
        abPhaseId: TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery.AbPhaseId? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SinglesendsLinkStatsResponse {
        try await self.contract.v3.marketing.stats.singlesends.links.list(
            id: self.id,
            TwilioSendGridContracts2.V3.Marketing.Stats.Singlesends.Links.Request.ListQuery(
                pageSize: pageSize,
                pageToken: pageToken,
                groupBy: groupBy,
                abVariationId: abVariationId,
                abPhaseId: abPhaseId
            )
        )
    }
}
