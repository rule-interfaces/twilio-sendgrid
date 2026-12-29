public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.SendIps {
    public struct Ip: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let ip: String
    }
}

extension Twilio.SendGrid.Path.V3.SendIps {
    public func ip(_ ip: String) -> Twilio.SendGrid.Path.V3.SendIps.Ip { .init(contract: contract, ip: ip) }
}

extension Twilio.SendGrid.Path.V3.SendIps.Ip {
    public func get(includeRegion: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Get {
        try await self.contract.v3.sendIps.ips.get(ip: self.ip, TwilioSendGridContracts2.V3.SendIps.Ips.Request.GetQuery(includeRegion: includeRegion))
    }

    public func update(isAutoWarmup: Bool? = nil, isParentAssigned: Bool? = nil, isEnabled: Bool? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.Update {
        try await self.contract.v3.sendIps.ips.update(
            ip: self.ip,
            TwilioSendGridContracts2.V3.SendIps.Ips.Request.Update(isAutoWarmup: isAutoWarmup, isParentAssigned: isParentAssigned, isEnabled: isEnabled)
        )
    }

    public func subusersBatchAdd(subusers: [String]) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts2.V3.SendIps.Ips.Reply.SubusersBatchAdd {
        try await self.contract.v3.sendIps.ips.subusersBatchAdd(ip: self.ip, TwilioSendGridContracts2.V3.SendIps.Ips.Request.SubusersBatchAdd(subusers: subusers))
    }

    public func subusersBatchDelete(subusers: [String]) async throws(Twilio.SendGrid.Failure) {
        try await self.contract.v3.sendIps.ips.subusersBatchDelete(ip: self.ip, TwilioSendGridContracts2.V3.SendIps.Ips.Request.SubusersBatchDelete(subusers: subusers))
    }
}
