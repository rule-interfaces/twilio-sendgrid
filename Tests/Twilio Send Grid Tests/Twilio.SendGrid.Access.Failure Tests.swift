import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing
import Twilio_Send_Grid

@Suite struct `Twilio.SendGrid.Access.Failure Tests` {}

extension `Twilio.SendGrid.Access.Failure Tests` {
    @Test
    func `a call that gets no answer is unreachable`() async {
        struct Offline: Swift.Error {}
        let api = Twilio.SendGrid.API(sending: { _ in throw Offline() })

        await #expect(throws: Twilio.SendGrid.Access.Failure.unreachable) {
            _ = try await Twilio.SendGrid.Path(api).v3.apiKeys.create(name: "Ada", scopes: ["mail.send"])
        }
    }

    @Test
    func `an answer that cannot be read is unreadable`() async {
        let api = Twilio.SendGrid.API(sending: { _ in HTTP.Router.Response(status: .ok) })

        await #expect(throws: Twilio.SendGrid.Access.Failure.unreadable) {
            _ = try await Twilio.SendGrid.Path(api).v3.apiKeys.create(name: "Ada", scopes: ["mail.send"])
        }
    }

    @Test(arguments: [("from", "invalid request"), (nil, nil)] as [(Swift.String?, Swift.String?)])
    func `a refusal is written as it is read`(field: Swift.String?, reason: Swift.String?) throws {
        let failure = Twilio.SendGrid.Access.Failure.refused(.badRequest, field: field, reason: reason)
        var response = HTTP.Router.Response(status: .ok)
        try Twilio.SendGrid.Access.Failure.refusal.serialize(failure, into: &response)

        #expect(try Twilio.SendGrid.Access.Failure.refusal.parse(&response) == failure)
    }

    @Test
    func `a failure without a refusal is not written`() {
        var response = HTTP.Router.Response(status: .ok)

        #expect(throws: HTTP.Router.Error.unprintable) {
            try Twilio.SendGrid.Access.Failure.refusal.serialize(.unreachable, into: &response)
        }
    }
}
