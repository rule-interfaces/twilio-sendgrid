public import Coder
public import IETF_RFC_791
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Subuser {
    public struct Ips: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let subuserName: String
    }
}

extension Twilio.SendGrid.Path.V3.Subuser {
    public var ips: Twilio.SendGrid.Path.V3.Subuser.Ips { .init(contract: contract, subuserName: subuserName) }
}

extension Twilio.SendGrid.Path.V3.Subuser.Ips {
    public func replace(_ request: [Coder::Coder.Text<IETF.RFC.`791`.IPv4.Address>]) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts3.V3.Subusers.Ips.Reply.Replace {
        try await self.contract.v3.subusers.ips.replace(subuserName: self.subuserName, request)
    }
}
