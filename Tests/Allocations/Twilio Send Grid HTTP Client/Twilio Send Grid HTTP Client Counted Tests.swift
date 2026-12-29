#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import HTTP
    import HTTP_Client
    import IETF_RFC_3986
    import IETF_RFC_9110
    import Testing
    import Twilio_Send_Grid_Access
    import Twilio_Send_Grid_HTTP_Client

    extension Allocations {
        @Test
        func `Origins`() {
            Self.record("Twilio.SendGrid.origin(of:)", expected: 2) {
                do throws(IETF.RFC.`3986`.Error) {
                    Benchmark.consume(try Twilio.SendGrid.origin(of: .eu))
                } catch {}
            }
        }

        @Test
        func `Clients with a key`() {
            let network = HTTP.Client { _ throws(HTTP.Client.Error) in
                IETF.RFC.`9110`.Message.Response(status: .ok, headers: [], content: [])
            }
            let origin = IETF.RFC.`3986`.URI(unchecked: "https://api.sendgrid.com")
            let key: Twilio.SendGrid.Key = "key"
            Self.record("Twilio.SendGrid.client(at:key:over:)", expected: 11) {
                do throws(IETF.RFC.`9110`.Field.Error) {
                    Benchmark.consume(try Twilio.SendGrid.client(at: origin, key: key, over: network))
                } catch {}
            }
        }
    }
#endif
