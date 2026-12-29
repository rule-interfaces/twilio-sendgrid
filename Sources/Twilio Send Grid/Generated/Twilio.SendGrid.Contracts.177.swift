public import Coder
public import Email
public import Twilio_Send_Grid_Contracts_3
public import Twilio_Send_Grid_Types

extension Twilio.SendGrid.Path.V3.Sso {
    public struct Teammate: Sendable {
        package let contract: TwilioSendGridContracts.API
        package let username: Coder::Coder.Text<Email::Email.Address>
    }
}

extension Twilio.SendGrid.Path.V3.Sso {
    public func teammate(_ username: Coder::Coder.Text<Email::Email.Address>) -> Twilio.SendGrid.Path.V3.Sso.Teammate { .init(contract: contract, username: username) }
}

extension Twilio.SendGrid.Path.V3.Sso.Teammate {
    public func update(
        firstName: String,
        lastName: String,
        isAdmin: Bool? = nil,
        persona: TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.Persona? = nil,
        scopes: [String]? = nil,
        hasRestrictedSubuserAccess: Bool? = nil,
        subuserAccess: [TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update.SubuserAccess]? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.PatchSsoTeammates200 {
        try await self.contract.v3.sso.teammates.update(
            username: self.username,
            TwilioSendGridContracts3.V3.Sso.Teammates.Request.Update(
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
