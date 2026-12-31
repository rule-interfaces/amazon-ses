public import JSON

extension Amazon.SES {
    public static func origin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(28 + region.utf8.count)
        address += "https://email."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func dualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(22 + region.utf8.count)
        address += "https://email."
        address += region
        address += ".api.aws"
        return address
    }

    public static func fipsOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(33 + region.utf8.count)
        address += "https://email-fips."
        address += region
        address += ".amazonaws.com"
        return address
    }

    public static func fipsDualStackOrigin(region: String = "us-east-1") -> String {
        var address = ""
        address.reserveCapacity(27 + region.utf8.count)
        address += "https://email-fips."
        address += region
        address += ".api.aws"
        return address
    }
}

extension Amazon.SES {
    public static func has(_ json: JSON, _ keys: [String]) -> Bool {
        let present = Swift.Set((json.object ?? []).map(\.key))
        return keys.allSatisfy(present.contains)
    }
}

extension Amazon.SES {
    public struct Alternatives<Output>: Sendable {
        let read: @Sendable (JSON) throws(JSON.Error) -> Output
        let write: @Sendable (Output) throws(JSON.Error) -> JSON

        public init(
            read: @escaping @Sendable (JSON) throws(JSON.Error) -> Output,
            write: @escaping @Sendable (Output) throws(JSON.Error) -> JSON
        ) {
            self.read = read
            self.write = write
        }
    }
}

extension Amazon.SES.Alternatives: JSON.Coding {
    public typealias Input = JSON.Span.Stream
    public typealias Failure = JSON.Error

    public func parse(_ input: inout JSON.Span.Stream) throws(JSON.Error) -> Output { try read(try JSON.coder.parse(&input)) }

    public func serialize(_ output: borrowing Output, into buffer: inout Buffer) throws(JSON.Error) {
        JSON.Encode.encode(try write(copy output).value, into: &buffer)
    }
}
