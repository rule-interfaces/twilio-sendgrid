import Coder_Macros
public import JSON
public import JSON_Macros

extension Twilio.SendGrid.Access.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var errors: [JSON]?

        public init(errors: [JSON]? = nil) {
            self.errors = errors
        }
    }
}

extension Twilio.SendGrid.Access.Failure.Explanation {
    public var field: String? { member("field") }

    public var reason: String? { member("message") }

    private func member(_ key: String) -> String? {
        guard let value = errors?.first?.object?.first(where: { $0.key == key })?.value else { return nil }
        do throws(JSON.Error) {
            return try String.coder.parse(json: value)
        } catch {
            return nil
        }
    }
}
