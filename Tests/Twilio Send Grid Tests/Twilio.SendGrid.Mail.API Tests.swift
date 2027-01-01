import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Testing
import Twilio_Send_Grid_Mail
import Twilio_Send_Grid_Test_Support

@Suite struct `Twilio.SendGrid.Mail.API Tests` {}

extension `Twilio.SendGrid.Mail.API Tests` {
    static func text(_ content: [Byte]?) -> Swift.String {
        Swift::String(decoding: (content ?? []).map(\.bitPattern), as: UTF8.self)
    }

    static func json(_ text: Swift.String) throws -> JSON {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try JSON.coder.parse(bytes.span)
    }

    static func answering(
        _ status: IETF.RFC.`9110`.Status,
        _ body: Swift.String = ""
    ) -> Twilio.SendGrid.Mail.Path {
        Twilio.SendGrid.Mail.Path(
            Twilio.SendGrid.Mail.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    static var message: TwilioSendGridMailContracts.API.V3.Mail.Send.Request.Create {
        .init(
            personalizations: [.init(to: [.init(email: .init(text: "alex@example.com"), name: "Alex")])],
            from: .init(email: .init(text: "orders@example.com"), name: "Example Orders"),
            subject: "Hello",
            content: [.init(type: "text/plain", value: "Hi")]
        )
    }

    @Test
    func `a mail send is written as the description's request`() throws {
        let call: Twilio.SendGrid.Mail.API.Call = .v3(.mail(.send(.create(.init(.init(), Self.message)))))
        let request = try Twilio.SendGrid.Mail.API.router.request(for: call)

        #expect(request.method == .post)
        #expect(request.target.reference == "/v3/mail/send")
        #expect(request.headers[.contentType].map(\.text) == ["application/json"])
        #expect(
            try Self.json(Self.text(request.content))
                == Self.json(
                    #"{"personalizations":[{"to":[{"email":"alex@example.com","name":"Alex"}]}],"from":{"email":"orders@example.com","name":"Example Orders"},"subject":"Hello","content":[{"type":"text/plain","value":"Hi"}]}"#
                )
        )
        #expect(try Twilio.SendGrid.Mail.API.Laws.reads(call))
    }

    @Test
    func `the reply of the description's batch ID is read`() async throws {
        let reply = try await Self.answering(.created, #"{"batch_id":"AsdFgHjklQweRTYuIop"}"#).v3.mail.batch.create()

        #expect(reply.batchId == "AsdFgHjklQweRTYuIop")
    }

    @Test
    func `a refusal says which field and why`() async throws {
        let api = Self.answering(.badRequest, #"{"errors":[{"message":"invalid request","field":"from"}]}"#)
        let message = Self.message

        await #expect(throws: Twilio.SendGrid.Mail.Failure.refused(.badRequest, field: "from", reason: "invalid request")) {
            try await api.v3.mail.send.create(
                personalizations: message.personalizations,
                from: message.from,
                subject: message.subject,
                content: message.content
            )
        }
    }
}
