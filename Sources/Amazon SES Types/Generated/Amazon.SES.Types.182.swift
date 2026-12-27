import Coder_Macros
public import IETF_RFC_4648
public import JSON
import JSON_IETF_RFC_4648
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Attachment: Hashable, Sendable, JSON.Coded {
        @Named("RawContent")
        public var rawContent: IETF.RFC.`4648`.Base64.Bytes
        @Named("FileName")
        public var fileName: String
        @Named("ContentDisposition")
        public var contentDisposition: Amazon.SES.Attachment.ContentDisposition?
        @Named("ContentDescription")
        public var contentDescription: String?
        @Named("ContentId")
        public var contentId: String?
        @Named("ContentTransferEncoding")
        public var contentTransferEncoding: Amazon.SES.Attachment.ContentTransferEncoding?
        @Named("ContentType")
        public var contentType: String?

        public init(
            rawContent: IETF.RFC.`4648`.Base64.Bytes,
            fileName: String,
            contentDisposition: Amazon.SES.Attachment.ContentDisposition? = nil,
            contentDescription: String? = nil,
            contentId: String? = nil,
            contentTransferEncoding: Amazon.SES.Attachment.ContentTransferEncoding? = nil,
            contentType: String? = nil
        ) {
            self.rawContent = rawContent
            self.fileName = fileName
            self.contentDisposition = contentDisposition
            self.contentDescription = contentDescription
            self.contentId = contentId
            self.contentTransferEncoding = contentTransferEncoding
            self.contentType = contentType
        }
    }
}

extension Amazon.SES.Attachment.ContentDisposition {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ATTACHMENT": .attachment
            case "INLINE": .inline
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .attachment: "ATTACHMENT"
        case .inline: "INLINE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.Attachment.ContentTransferEncoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "BASE64": .base64
            case "QUOTED_PRINTABLE": .quotedPrintable
            case "SEVEN_BIT": .sevenBit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .base64: "BASE64"
        case .quotedPrintable: "QUOTED_PRINTABLE"
        case .sevenBit: "SEVEN_BIT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.Attachment {
    public enum ContentDisposition: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case attachment
        case inline
        case other(String)
    }
}

extension Amazon.SES.Attachment {
    public enum ContentTransferEncoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case base64
        case quotedPrintable
        case sevenBit
        case other(String)
    }
}
