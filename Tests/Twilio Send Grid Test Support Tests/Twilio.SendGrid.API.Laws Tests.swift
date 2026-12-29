import Byte
import HTTP
import HTTP_Router
import Testing
import Twilio_Send_Grid
import Twilio_Send_Grid_Test_Support

@Suite struct `Twilio.SendGrid.API.Laws Tests` {}

extension `Twilio.SendGrid.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let call: Twilio.SendGrid.API.Call = .v3(.templates(.delete(.init(templateId: "d-123abc", .init()))))
        let api = Twilio.SendGrid.API(sending: { request in
            guard request.target.reference == "/v3/templates/d-123abc" else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .noContent)
        })

        #expect(try Twilio.SendGrid.API.router.request(for: call).target.reference == "/v3/templates/d-123abc")
        #expect(try Twilio.SendGrid.API.Laws.reads(call))
        try await Twilio.SendGrid.Path(api).v3.template("d-123abc").delete()
    }
}
