#if HTTPClient
    import Byte
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Synchronization
    import Testing
    import Twilio_Send_Grid
    import Twilio_Send_Grid_HTTP_Client

    @Suite struct `Twilio.SendGrid Tests` {}

    extension `Twilio.SendGrid Tests` {
        @Test
        func `the client sends a whole request to the region, with the key`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: #"{"result":[]}"#.utf8.map(Byte.init(bitPattern:)))
            }
            let client = try Twilio.SendGrid.client(at: Twilio.SendGrid.origin(of: .eu), key: "key", over: network)
            _ = try await Twilio.SendGrid.Path(Twilio.SendGrid.API(over: client)).v3.apiKeys.create(.init(), .init(name: "Ada", scopes: ["mail.send"]))
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://api.eu.sendgrid.com/v3/api_keys")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer key"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                Swift::String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"name":"Ada","scopes":["mail.send"]}"#
            )
        }
    }
#endif
