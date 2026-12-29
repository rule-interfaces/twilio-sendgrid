public import Coder
public import Email
public import IETF_RFC_791
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3 {
    public struct Subusers: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3 {
    public var subusers: Twilio.SendGrid.Path.V3.Subusers { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Subusers {
    public func list(
        username: String? = nil,
        limit: Int64? = nil,
        region: TwilioSendGridContracts3.V3.Subusers.Request.ListQuery.Region? = nil,
        includeRegion: Bool? = nil,
        offset: Int64? = nil
    ) async throws(Twilio.SendGrid.Failure) -> [Twilio.SendGrid.Subuser] {
        try await self.contract.v3.subusers.list(TwilioSendGridContracts3.V3.Subusers.Request.ListQuery(username: username, limit: limit, region: region, includeRegion: includeRegion, offset: offset))
    }

    public func create(
        username: String,
        email: Coder::Coder.Text<Email::Email.Address>,
        password: String,
        ips: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>],
        region: TwilioSendGridContracts3.V3.Subusers.Request.Create.Region? = nil,
        includeRegion: Bool? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.SubuserPost {
        try await self.contract.v3.subusers.create(
            TwilioSendGridContracts3.V3.Subusers.Request.Create(username: username, email: email, password: password, ips: ips, region: region, includeRegion: includeRegion)
        )
    }
}
