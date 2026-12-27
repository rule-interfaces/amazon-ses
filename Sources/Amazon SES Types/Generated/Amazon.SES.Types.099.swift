import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IdentityCertificate: Hashable, Sendable, JSON.Coded {
        @Named("FromAddress")
        public var fromAddress: String?
        @Named("Status")
        public var status: Amazon.SES.IdentityCertificate.Status?
        @Named("CertificateArn")
        public var certificateArn: String?
        @Named("CertificateExpiryTime")
        public var certificateExpiryTime: Double?

        public init(fromAddress: String? = nil, status: Amazon.SES.IdentityCertificate.Status? = nil, certificateArn: String? = nil, certificateExpiryTime: Double? = nil) {
            self.fromAddress = fromAddress
            self.status = status
            self.certificateArn = certificateArn
            self.certificateExpiryTime = certificateExpiryTime
        }
    }
}

extension Amazon.SES.IdentityCertificate.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PROVISIONING": .provisioning
            case "INACTIVE": .inactive
            case "DEPROVISIONING": .deprovisioning
            case "ACTIVE": .active
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .provisioning: "PROVISIONING"
        case .inactive: "INACTIVE"
        case .deprovisioning: "DEPROVISIONING"
        case .active: "ACTIVE"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.IdentityCertificate {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case provisioning
        case inactive
        case deprovisioning
        case active
        case failed
        case other(String)
    }
}
