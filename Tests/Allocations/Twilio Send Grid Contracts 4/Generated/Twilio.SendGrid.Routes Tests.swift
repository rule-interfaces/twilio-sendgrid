#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Twilio_Send_Grid_Contracts_4

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Click.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Click.Get.route) }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Click.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Click.Update.route) }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Get.route", expected: 4) {
                Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Get.route)
            }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Update.route", expected: 4) {
                Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.GoogleAnalytics.Update.route)
            }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Open.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Open.Get.route) }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Open.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Open.Update.route) }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Get.route) }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Update.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Subscription.Update.route)
            }
            Self.record("TwilioSendGridContracts4.V3.TrackingSettings.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.TrackingSettings.Get.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.Domains.Get.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.Resend.Send.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.Resend.Send.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.StepsCompleted.Get.route", expected: 3) {
                Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.StepsCompleted.Get.route)
            }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.Verify.Get.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.Verify.Get.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.List.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.List.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.Create.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.Create.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.Update.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.Update.route) }
            Self.record("TwilioSendGridContracts4.V3.VerifiedSenders.Delete.route", expected: 3) { Benchmark.consume(TwilioSendGridContracts4.V3.VerifiedSenders.Delete.route) }
        }
    }
#endif
