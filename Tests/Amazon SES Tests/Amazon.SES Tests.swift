#if HTTPClient
    import Amazon_SES
    import Amazon_SES_HTTP_Client
    import Amazon_Signature
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Amazon.SES Tests` {}

    extension `Amazon.SES Tests` {
        @Test
        func `an email goes to its region's address, signed for that region and for SES`() async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: bytes("{\"MessageId\":\"0100\"}"))
            }
            let credential = Amazon.Signature.Credential(id: "AKIDEXAMPLE", secret: "wJalrXUtnFEMI/K7MDENG+bPxRfiCYEXAMPLEKEY", token: "session")
            let client = Amazon.SES.client(credential: credential, region: "eu-west-1", now: { 1_440_938_160 }, over: network)
            let ses = Amazon.SES.API(over: client)

            let sent = try await ses.v2.email.outboundEmails.sendEmail(
                .init(
                    content: .init(simple: .init(subject: .init(data: "Hello"), body: .init(text: .init(data: "Hi")))),
                    fromEmailAddress: "from@example.com",
                    destination: .init(toAddresses: ["to@example.com"])
                )
            )
            let request = try #require(asked.withLock { $0.first })

            #expect(request.method == .post)
            #expect(request.target.reference == "https://email.eu-west-1.amazonaws.com/v2/email/outbound-emails")
            #expect(request.headers[.contentType].first?.text == "application/json")
            #expect(request.headers[.init(unchecked: "x-amz-date")].first?.text == "20150830T123600Z")
            #expect(request.headers[.init(unchecked: "x-amz-security-token")].first?.text == "session")
            let authorization = try #require(request.headers[.authorization].first?.text)
            #expect(authorization.hasPrefix("AWS4-HMAC-SHA256 Credential=AKIDEXAMPLE/20150830/eu-west-1/ses/aws4_request, "))
            #expect(
                try Example.members(request.content)
                    == [
                        ".Content.Simple.Body.Text.Data=\"Hi\"", ".Content.Simple.Body.Text{}", ".Content.Simple.Body{}",
                        ".Content.Simple.Subject.Data=\"Hello\"", ".Content.Simple.Subject{}", ".Content.Simple{}", ".Content{}",
                        ".Destination.ToAddresses[0]=\"to@example.com\"", ".Destination.ToAddresses[]", ".Destination{}",
                        ".FromEmailAddress=\"from@example.com\"", "{}",
                    ].sorted()
            )
            #expect(sent.messageId == "0100")
        }
    }
#endif
