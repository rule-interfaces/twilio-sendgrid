public import Twilio_Send_Grid_Contracts_2

extension Twilio.SendGrid.Path.V3 {
    public struct Campaigns: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var campaigns: Twilio.SendGrid.Path.V3.Campaigns { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Campaigns {
    public func list(limit: Int64? = nil, offset: Int64? = nil, onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Campaigns.Reply.List {
        try await self.contract.v3.campaigns.list(
            TwilioSendGridContracts2.V3.Campaigns.Request.ListQuery(limit: limit, offset: offset),
            TwilioSendGridContracts2.V3.Campaigns.Request.ListHeaders(onBehalfOf: onBehalfOf)
        )
    }

    public func create(
        title: String,
        subject: String? = nil,
        senderId: Int64? = nil,
        listIds: [Int64]? = nil,
        segmentIds: [Int64]? = nil,
        categories: [String]? = nil,
        suppressionGroupId: Int64? = nil,
        customUnsubscribeUrl: String? = nil,
        ipPool: String? = nil,
        htmlContent: String? = nil,
        plainContent: String? = nil,
        editor: TwilioSendGridContracts2.V3.Campaigns.Request.Create.Editor? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.Campaigns2xx {
        try await self.contract.v3.campaigns.create(
            TwilioSendGridContracts2.V3.Campaigns.Request.CreateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts2.V3.Campaigns.Request.Create(
                title: title,
                subject: subject,
                senderId: senderId,
                listIds: listIds,
                segmentIds: segmentIds,
                categories: categories,
                suppressionGroupId: suppressionGroupId,
                customUnsubscribeUrl: customUnsubscribeUrl,
                ipPool: ipPool,
                htmlContent: htmlContent,
                plainContent: plainContent,
                editor: editor
            )
        )
    }
}
