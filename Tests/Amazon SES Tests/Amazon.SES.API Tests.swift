import Amazon_SES
import Amazon_SES_Test_Support
import Byte
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import IETF_RFC_9110
import JSON
import Synchronization
import Testing

@Suite struct `Amazon.SES.API Tests` {}

extension `Amazon.SES.API Tests` {
    @Test(arguments: try Example.all())
    func `each request and reply of the model is read and written as Amazon states it`(example: Example) async throws {
        // SAFETY: a Mutex, not an actor: it guards one short write and one read of this request, none across an await; no atomic holds it.
        let sent = Mutex<HTTP.Router.Request?>(nil)
        var reply: [UInt8] = []
        if let output = example.output { try JSON.coder.serialize(output, into: &reply) }
        let answered = reply.map(Byte.init(bitPattern:))
        let ses = Amazon.SES.API(sending: { (request: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            sent.withLock { $0 = request }
            return HTTP.Router.Response(status: .ok, headers: [], content: answered)
        })
        let asked = try example.request

        let answer = await HTTP.answer(asked, with: ses)

        let request = try #require(sent.withLock { $0 })
        #expect(request.method == asked.method)
        #expect(request.target.reference == asked.target.reference)
        #expect(try Example.members(request.content) == Example.members(asked.content))
        let replies = example.output?.object?.isEmpty == false
        #expect(answer.status == (replies ? .ok : .noContent))
        if replies, let output = example.output { #expect(try Example.members(answer.content) == Example.flat(output).sorted()) }
    }

    @Test
    func `the model gives examples of five operations`() throws {
        let examples = try Example.all()

        #expect(examples.count == 6)
        #expect(Set(examples.map(\.operation)).count == 5)
    }

    @Test
    func `a call's filters stand in its query`() throws {
        let call = Amazon.SES.API.Call.v2(.email(.suppression(.addresses(.listSuppressedDestinations(.init(pageSize: 2))))))
        let request = try Amazon.SES.API.router.request(for: call)

        #expect(request.method == .get)
        #expect(request.target.reference == "/v2/email/suppression/addresses?PageSize=2")
        #expect(try Amazon.SES.API.Laws.reads(call))
    }

    @Test
    func `each address of a region is the one the model's rules give`() {
        #expect(Amazon.SES.origin(region: "eu-west-1") == "https://email.eu-west-1.amazonaws.com")
        #expect(Amazon.SES.dualStackOrigin(region: "eu-west-1") == "https://email.eu-west-1.api.aws")
        #expect(Amazon.SES.fipsOrigin(region: "us-east-1") == "https://email-fips.us-east-1.amazonaws.com")
        #expect(Amazon.SES.fipsDualStackOrigin(region: "us-east-1") == "https://email-fips.us-east-1.api.aws")
    }
}
