#if (os(macOS) || os(Linux)) && !DEBUG
    import Amazon_SES_Types
    import Benchmark
    import Byte
    import HTTP
    import HTTP_Router
    import HTTP_Router_Interface
    import IETF_RFC_9110
    import JSON
    import Testing

    extension Allocations {
        @Test
        func `Failure of a call`() {
            Self.record("Amazon.SES.Failure.unreachable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SES.Failure.unreachable(HTTP.Router.Error.mismatch))
            }
            Self.record("Amazon.SES.Failure.unreadable(_:)", expected: 0) {
                Benchmark.consume(Amazon.SES.Failure.unreadable(.mismatch))
            }
        }

        @Test
        func `Refusal without a document`() {
            let refusal = Amazon.SES.Failure.refusal
            let refused = Amazon.SES.Failure.refused(.badRequest, reason: nil)
            Self.record("Amazon.SES.Failure.Refusal.parse(_:)", expected: 0) {
                var response = HTTP.Router.Response(status: .badRequest)
                do throws(HTTP.Router.Error) { Benchmark.consume(try refusal.parse(&response)) } catch {}
            }
            Self.record("Amazon.SES.Failure.Refusal.serialize(_:into:)", expected: 0) {
                var response = HTTP.Router.Response(status: .ok)
                do throws(HTTP.Router.Error) { try refusal.serialize(refused, into: &response) } catch {}
                Benchmark.consume(response)
            }
        }

        @Test
        func `Addresses of a region`() {
            // CEILING: an address is text built from the region, longer than a string holds in place.
            Self.record("Amazon.SES.origin(region:)", expected: 3) { Benchmark.consume(Amazon.SES.origin(region: "eu-west-1")) }
            Self.record("Amazon.SES.dualStackOrigin(region:)", expected: 2) { Benchmark.consume(Amazon.SES.dualStackOrigin(region: "eu-west-1")) }
            Self.record("Amazon.SES.fipsOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.SES.fipsOrigin(region: "eu-west-1")) }
            Self.record("Amazon.SES.fipsDualStackOrigin(region:)", expected: 3) { Benchmark.consume(Amazon.SES.fipsDualStackOrigin(region: "eu-west-1")) }
        }

        @Test
        func `Mirrors that hide a value`() {
            let details = Amazon.SES.AccountDetails(websiteUrl: "value")
            let setup = Amazon.SES.CreateDnsSetupUrlResponse(setupRecords: .init(), setupUrl: "value")
            // CEILING: a mirror whose children are read from the value makes four allocations of the standard library's and the list of them.
            Self.record("Amazon.SES.AccountDetails.customMirror", expected: 5) { Benchmark.consume(details.customMirror) }
            Self.record("Amazon.SES.CreateDnsSetupUrlResponse.customMirror", expected: 5) { Benchmark.consume(setup.customMirror) }
        }

        @Test
        func `Choice read from a stream`() {
            let choice = Amazon.SES.Alternatives<Int>(read: { _ in 0 }, write: { _ in JSON.object([]) })
            let content: [Byte] = []
            Self.record("Amazon.SES.Alternatives.parse(_:)", expected: 0) { Self.parse(choice, from: content.span) }
        }

        static func parse(_ choice: Amazon.SES.Alternatives<Int>, from content: borrowing Swift.Span<Byte>) {
            var stream = JSON.Span.Stream(content)
            do throws(JSON.Error) { Benchmark.consume(try choice.parse(&stream)) } catch {}
        }
    }
#endif
