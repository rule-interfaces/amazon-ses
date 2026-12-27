import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenantInfo: Hashable, Sendable, JSON.Coded {
        @Named("TenantName")
        public var tenantName: String?
        @Named("TenantId")
        public var tenantId: String?
        @Named("TenantArn")
        public var tenantArn: String?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("SendingStatus")
        public var sendingStatus: Amazon.SES.TenantInfo.SendingStatus?

        public init(tenantName: String? = nil, tenantId: String? = nil, tenantArn: String? = nil, createdTimestamp: Double? = nil, sendingStatus: Amazon.SES.TenantInfo.SendingStatus? = nil) {
            self.tenantName = tenantName
            self.tenantId = tenantId
            self.tenantArn = tenantArn
            self.createdTimestamp = createdTimestamp
            self.sendingStatus = sendingStatus
        }
    }
}

extension Amazon.SES.TenantInfo.SendingStatus {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ENABLED": .enabled
            case "REINSTATED": .reinstated
            case "DISABLED": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "ENABLED"
        case .reinstated: "REINSTATED"
        case .disabled: "DISABLED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.TenantInfo {
    public enum SendingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case reinstated
        case disabled
        case other(String)
    }
}
