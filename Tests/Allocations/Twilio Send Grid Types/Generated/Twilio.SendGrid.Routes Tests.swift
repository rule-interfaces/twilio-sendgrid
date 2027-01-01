#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Form
    import JSON
    import Testing
    import Twilio_Send_Grid_Types

    extension Allocations {
        @Test
        func `Routes 1`() {
            do {
                let bytes = [Byte](utf8: "1")
                let coder = Twilio.SendGrid.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                Self.record("Twilio.SendGrid.Alternatives.parse(_:)", expected: 0) {
                    let span = bytes.span
                    var events = JSON.Span.Stream(span)
                    do { Benchmark.consume(try coder.parse(&events)) } catch {}
                }
            }
            do {
                let coder = Twilio.SendGrid.Alternatives<Swift.Int64>(read: { _ in 1 }, write: { _ in JSON.null })
                let value = Swift.Int64(1)
                var buffer = Twilio.SendGrid.Alternatives<Swift.Int64>.Buffer()
                buffer.reserveCapacity(64)
                Self.record("Twilio.SendGrid.Alternatives.serialize(_:into:)", expected: 0) { do { Benchmark.consume(try coder.serialize(value, into: &buffer)) } catch {} }
            }
            Self.record("Twilio.SendGrid.Joined.Fields.shape", expected: 2) { Benchmark.consume(Twilio.SendGrid.Joined<Swift.Int64>.fields.shape) }
            do {
                var trail = Form.Shape.Trail()
                Self.record("Twilio.SendGrid.Joined.Fields.shape(in:)", expected: 2) { Benchmark.consume(Twilio.SendGrid.Joined<Swift.Int64>.fields.shape(in: &trail)) }
            }
            do {
                var node = Form.Node.value("1,2")
                Self.record("Twilio.SendGrid.Joined.Fields.parse(_:)", expected: 3) { do { Benchmark.consume(try Twilio.SendGrid.Joined<Swift.Int64>.fields.parse(&node)) } catch {} }
            }
            do {
                var node = Form.Node.empty
                let joined: Twilio.SendGrid.Joined<Swift.Int64> = [1, 2]
                Self.record("Twilio.SendGrid.Joined.Fields.serialize(_:into:)", expected: 0) {
                    do { Benchmark.consume(try Twilio.SendGrid.Joined<Swift.Int64>.fields.serialize(joined, into: &node)) } catch {}
                }
            }
        }
    }
#endif
