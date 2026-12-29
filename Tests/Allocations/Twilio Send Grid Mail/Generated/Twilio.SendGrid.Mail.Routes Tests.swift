#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_Send_Grid_Mail

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSendGridMailContracts.API.V3.Mail.Batch.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridMailContracts.API.V3.Mail.Batch.Create.route) }
            Self.record("TwilioSendGridMailContracts.API.V3.Mail.Batch.Get.route", expected: 2) { Benchmark.consume(TwilioSendGridMailContracts.API.V3.Mail.Batch.Get.route) }
            Self.record("TwilioSendGridMailContracts.API.V3.Mail.Send.Create.route", expected: 2) { Benchmark.consume(TwilioSendGridMailContracts.API.V3.Mail.Send.Create.route) }
        }
    }
#endif
