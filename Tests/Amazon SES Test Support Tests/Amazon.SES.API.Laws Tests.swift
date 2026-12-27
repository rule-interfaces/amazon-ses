import Amazon_SES
import Amazon_SES_Test_Support
import Testing

@Suite struct `Amazon.SES.API.Laws Tests` {}

extension `Amazon.SES.API.Laws Tests` {
    @Test
    func `a user names a call type and makes the call through the public import`() async throws {
        let request = Amazon.SES.API.V2.Email.OutboundEmails.Request.SendEmail(content: .init(raw: .init(data: .init(bytes: []))))
        let call: Amazon.SES.API.Call = .v2(.email(.outboundEmails(.sendEmail(request))))
        let sent = try Amazon.SES.API.router.request(for: call).content
        let ses = Amazon.SES.API(sending: { (asked: HTTP.Router.Request) async throws(Never) -> HTTP.Router.Response in
            guard asked.content == sent else { return HTTP.Router.Response(status: .notFound) }
            return HTTP.Router.Response(status: .ok, headers: [], content: "{\"MessageId\":\"0100\"}".utf8.map(Byte.init(bitPattern:)))
        })

        #expect(try Amazon.SES.API.Laws.reads(call))
        #expect(try await ses.v2.email.outboundEmails.sendEmail(request).messageId == "0100")
    }
}
