#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Form
    import Testing
    import Twilio_Send_Grid_Types

    extension Allocations {
        @Test
        func `Routes 1`() {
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
