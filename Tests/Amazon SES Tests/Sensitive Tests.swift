import Amazon_SES
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import Testing

@Suite struct `Sensitive Tests` {}

extension `Sensitive Tests` {
    static let secret = "hunter2"

    static func answered(_ body: String) -> Amazon.SES.API {
        Amazon.SES.API(sending: { _ in HTTP.Router.Response(status: .ok, headers: [], content: bytes(body)) })
    }

    static func expectHidden(_ value: Any, _ location: SourceLocation = #_sourceLocation) {
        for text in printed(value) {
            #expect(!text.contains(secret), sourceLocation: location)
            #expect(text.contains("hidden"), sourceLocation: location)
        }
    }

    @Test
    func `a request that holds a private key prints none of it`() {
        let signing = Amazon.SES.DkimSigningAttributes(domainSigningSelector: "demo", domainSigningPrivateKey: Self.secret)

        Self.expectHidden(signing)
        #expect(String(describing: signing).contains("demo"))
    }

    @Test
    func `a reply that holds what Amazon calls sensitive gives it, and prints none of it`() async throws {
        let ses = Self.answered("{\"SetupRecords\":{},\"SetupUrl\":\"\(Self.secret)\"}")

        let reply = try await ses.v2.email.identities.createDnsSetupUrl(emailIdentity: "example.com", .init())

        #expect(reply.setupUrl == Self.secret)
        Self.expectHidden(reply)
    }

    @Test
    func `a reply that cannot be read throws a failure without its words`() async throws {
        let ses = Self.answered("{\"SetupUrl\":\"\(Self.secret)\"}")
        do throws(Amazon.SES.Failure) {
            _ = try await ses.v2.email.identities.createDnsSetupUrl(emailIdentity: "example.com", .init())
            Issue.record("the reply was read")
        } catch {
            #expect(error == .unreadable)
            for text in printed(error) { #expect(!text.contains(Self.secret)) }
        }
    }
}
