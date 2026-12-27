import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantResource: Hashable, Sendable, JSON.Coded {
        @Named("ResourceType")
        public var resourceType: Amazon.SES.TenantResource.ResourceType?
        @Named("ResourceArn")
        public var resourceArn: String?

        public init(resourceType: Amazon.SES.TenantResource.ResourceType? = nil, resourceArn: String? = nil) {
            self.resourceType = resourceType
            self.resourceArn = resourceArn
        }
    }
}

extension Amazon.SES.TenantResource.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EMAIL_IDENTITY": .emailIdentity
            case "CONFIGURATION_SET": .configurationSet
            case "EMAIL_TEMPLATE": .emailTemplate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .emailIdentity: "EMAIL_IDENTITY"
        case .configurationSet: "CONFIGURATION_SET"
        case .emailTemplate: "EMAIL_TEMPLATE"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.TenantResource {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case emailIdentity
        case configurationSet
        case emailTemplate
        case other(String)
    }
}
