public import Twilio_Send_Grid_Contracts_2
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Ips {
    public struct Assigned: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Ips {
    public var assigned: Twilio.SendGrid.Path.V3.Ips.Assigned { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Ips.Assigned {
    public func list() async throws(Twilio.SendGrid.Failure) -> [TwilioSendGridContracts2.V3.Ips.Assigned.Reply.List] { try await self.contract.v3.ips.assigned.list() }
}
