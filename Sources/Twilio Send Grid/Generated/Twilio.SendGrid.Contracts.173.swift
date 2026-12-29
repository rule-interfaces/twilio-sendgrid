public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso {
    public struct Teammates: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.Sso {
    public var teammates: Twilio.SendGrid.Path.V3.Sso.Teammates { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.Sso.Teammates {
    public func create(
        email: Coder::Coder.Text<Email::Email.Address>,
        firstName: String,
        lastName: String,
        isAdmin: Bool? = nil,
        persona: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.Persona? = nil,
        scopes: [String]? = nil,
        hasRestrictedSubuserAccess: Bool? = nil,
        subuserAccess: [TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create.SubuserAccess]? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.PostSsoTeammates201 {
        try await self.contract.v3.sso.teammates.create(
            TwilioSendGridContracts3.V3.Sso.Teammates.Request.Create(
                email: email,
                firstName: firstName,
                lastName: lastName,
                isAdmin: isAdmin,
                persona: persona,
                scopes: scopes,
                hasRestrictedSubuserAccess: hasRestrictedSubuserAccess,
                subuserAccess: subuserAccess
            )
        )
    }
}
