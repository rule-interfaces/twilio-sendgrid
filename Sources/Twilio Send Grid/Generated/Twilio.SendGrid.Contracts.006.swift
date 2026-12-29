import Twilio_Send_Grid_Contracts_1
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Partners {
    public struct Offerings: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Partners {
    public var offerings: Twilio.SendGrid.Path.V3.Partners.Offerings { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Partners.Offerings {
    public func list() async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.AccountProvisioningCatalog { try await self.contract.v3.partners.offerings.list() }
}
