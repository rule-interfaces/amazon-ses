import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEmailIdentityResponse: Hashable, Sendable, JSON.Coded {
        @Named("IdentityType")
        public var identityType: Amazon.SES.CreateEmailIdentityResponse.IdentityType?
        @Named("VerifiedForSendingStatus")
        public var verifiedForSendingStatus: Bool?
        @Named("DkimAttributes")
        public var dkimAttributes: Amazon.SES.DkimAttributes?

        public init(identityType: Amazon.SES.CreateEmailIdentityResponse.IdentityType? = nil, verifiedForSendingStatus: Bool? = nil, dkimAttributes: Amazon.SES.DkimAttributes? = nil) {
            self.identityType = identityType
            self.verifiedForSendingStatus = verifiedForSendingStatus
            self.dkimAttributes = dkimAttributes
        }
    }
}

extension Amazon.SES.CreateEmailIdentityResponse.IdentityType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL_ADDRESS": .emailAddress
            case "DOMAIN": .domain
            case "MANAGED_DOMAIN": .managedDomain
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailAddress: "EMAIL_ADDRESS"
        case .domain: "DOMAIN"
        case .managedDomain: "MANAGED_DOMAIN"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.CreateEmailIdentityResponse {
    public enum IdentityType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailAddress
        case domain
        case managedDomain
        case other(String)
    }
}
