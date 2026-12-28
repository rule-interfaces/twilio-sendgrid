import Byte
public import Coder
public import HTTP
public import HTTP_Router
public import IETF_RFC_9110
import JSON

extension Twilio.SendGrid.Access.Failure {
    @frozen public struct Refusal: Sendable {
        public init() {}
    }
}

extension Twilio.SendGrid.Access.Failure.Refusal: Coding {
    public typealias Input = HTTP.Router.Response
    public typealias Output = Twilio.SendGrid.Access.Failure
    public typealias Buffer = HTTP.Router.Response
    public typealias Failure = HTTP.Router.Error
    public typealias Body = Never

    public func parse(_ input: inout HTTP.Router.Response) throws(HTTP.Router.Error) -> Twilio.SendGrid.Access.Failure {
        guard input.status.isClientError || input.status.isServerError else { throw .mismatch }
        var explanation: Twilio.SendGrid.Access.Failure.Explanation?
        if let content = input.content, !content.isEmpty {
            do throws(JSON.Error) {
                explanation = try Twilio.SendGrid.Access.Failure.Explanation.coder.parse(content.span)
            } catch {
                explanation = nil
            }
        }
        input.content = nil
        return .refused(input.status, field: explanation?.field, reason: explanation?.reason)
    }

    public func serialize(_ output: Twilio.SendGrid.Access.Failure, into buffer: inout HTTP.Router.Response) throws(HTTP.Router.Error) {
        guard case .refused(let status, let field, let reason) = output else { throw .unprintable }
        buffer.status = status
        guard field != nil || reason != nil else {
            buffer.content = nil
            return
        }
        var members: [(key: String, value: JSON)] = []
        if let reason { members.append((key: "message", value: .string(reason))) }
        if let field { members.append((key: "field", value: .string(field))) }
        var text: [UInt8] = []
        do throws(JSON.Error) {
            try Twilio.SendGrid.Access.Failure.Explanation.coder.serialize(
                Twilio.SendGrid.Access.Failure.Explanation(errors: [.object(members)]),
                into: &text
            )
        } catch {
            throw .unprintable
        }
        buffer.content = text.map(Byte.init(bitPattern:))
    }
}

extension Twilio.SendGrid.Access.Failure.Refusal: Swift.Equatable {}
extension Twilio.SendGrid.Access.Failure.Refusal: Swift.Hashable {}
