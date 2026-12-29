public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var ips: Twilio.SendGrid.Path.V3.Ips { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public func list(
        ip: String? = nil,
        excludeWhitelabels: Bool? = nil,
        limit: Int64? = nil,
        offset: Int64? = nil,
        subuser: String? = nil,
        sortByDirection: TwilioSendGridContracts2.V3.Ips.Request.ListQuery.SortByDirection? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Reply.List] {
        try await self.contract.v3.ips.list(
            TwilioSendGridContracts2.V3.Ips.Request.ListQuery(ip: ip, excludeWhitelabels: excludeWhitelabels, limit: limit, offset: offset, subuser: subuser, sortByDirection: sortByDirection)
        )
    }

    public func create(count: Int64, subusers: [String]? = nil, warmup: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.Ips.Reply.Create {
        try await self.contract.v3.ips.create(TwilioSendGridContracts2.V3.Ips.Request.Create(count: count, subusers: subusers, warmup: warmup))
    }
}
