public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.SendIps {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.SendIps {
    public var ips: Twilio.SendGrid.Path.V3.SendIps.Ips { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.SendIps.Ips {
    public func list(
        ip: String? = nil,
        limit: Int64? = nil,
        afterKey: Int64? = nil,
        beforeKey: String? = nil,
        isLeased: Bool? = nil,
        isEnabled: Bool? = nil,
        isParentAssigned: Bool? = nil,
        pool: String? = nil,
        startAddedAt: Int64? = nil,
        endAddedAt: Int64? = nil,
        region: TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery.Region? = nil,
        includeRegion: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.List {
        try await self.contract.v3.sendIps.ips.list(
            TwilioSendGridContracts2.V3.SendIps.Ips.Request.ListQuery(
                ip: ip,
                limit: limit,
                afterKey: afterKey,
                beforeKey: beforeKey,
                isLeased: isLeased,
                isEnabled: isEnabled,
                isParentAssigned: isParentAssigned,
                pool: pool,
                startAddedAt: startAddedAt,
                endAddedAt: endAddedAt,
                region: region,
                includeRegion: includeRegion
            )
        )
    }

    public func create(
        isAutoWarmup: Bool,
        isParentAssigned: Bool,
        subusers: [String]? = nil,
        region: TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create.Region? = nil,
        includeRegion: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Create {
        try await self.contract.v3.sendIps.ips.create(
            TwilioSendGridContracts2.V3.SendIps.Ips.Request.Create(isAutoWarmup: isAutoWarmup, isParentAssigned: isParentAssigned, subusers: subusers, region: region, includeRegion: includeRegion)
        )
    }
}
