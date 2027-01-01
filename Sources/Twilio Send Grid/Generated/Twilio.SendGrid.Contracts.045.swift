public import Twilio_Send_Grid_Contracts_1

extension Twilio.SendGrid.Path.V3.User {
    public struct Profile: Sendable {
        package let contract: TwilioSendGridContracts.API
    }
}

extension Twilio.SendGrid.Path.V3.User {
    public var profile: Twilio.SendGrid.Path.V3.User.Profile { .init(contract: contract) }
}

extension Twilio.SendGrid.Path.V3.User.Profile {
    public func get(onBehalfOf: String? = nil) async throws(Twilio.SendGrid.Failure) -> TwilioSendGridContracts1.V3.User.Profile.Reply.Get {
        try await self.contract.v3.user.profile.get(TwilioSendGridContracts1.V3.User.Profile.Request.GetHeaders(onBehalfOf: onBehalfOf))
    }

    public func update(
        address: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        company: String? = nil,
        country: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        phone: String? = nil,
        state: String? = nil,
        website: String? = nil,
        zip: String? = nil,
        onBehalfOf: String? = nil
    ) async throws(Twilio.SendGrid.Failure) -> Twilio.SendGrid.UserProfile {
        try await self.contract.v3.user.profile.update(
            TwilioSendGridContracts1.V3.User.Profile.Request.UpdateHeaders(onBehalfOf: onBehalfOf),
            TwilioSendGridContracts1.V3.User.Profile.Request.Update(
                address: address,
                address2: address2,
                city: city,
                company: company,
                country: country,
                firstName: firstName,
                lastName: lastName,
                phone: phone,
                state: state,
                website: website,
                zip: zip
            )
        )
    }
}
