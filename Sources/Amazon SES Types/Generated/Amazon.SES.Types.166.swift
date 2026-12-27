import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReputationEntity: Hashable, Sendable, JSON.Coded {
        @Named("ReputationEntityReference")
        public var reputationEntityReference: String?
        @Named("ReputationEntityType")
        public var reputationEntityType: String?
        @Named("ReputationManagementPolicy")
        public var reputationManagementPolicy: String?
        @Named("CustomerManagedStatus")
        public var customerManagedStatus: Amazon.SES.StatusRecord?
        @Named("AwsSesManagedStatus")
        public var awsSesManagedStatus: Amazon.SES.StatusRecord?
        @Named("SendingStatusAggregate")
        public var sendingStatusAggregate: Amazon.SES.ReputationEntity.SendingStatusAggregate?
        @Named("ReputationImpact")
        public var reputationImpact: Amazon.SES.ReputationEntity.ReputationImpact?

        public init(
            reputationEntityReference: String? = nil,
            reputationEntityType: String? = nil,
            reputationManagementPolicy: String? = nil,
            customerManagedStatus: Amazon.SES.StatusRecord? = nil,
            awsSesManagedStatus: Amazon.SES.StatusRecord? = nil,
            sendingStatusAggregate: Amazon.SES.ReputationEntity.SendingStatusAggregate? = nil,
            reputationImpact: Amazon.SES.ReputationEntity.ReputationImpact? = nil
        ) {
            self.reputationEntityReference = reputationEntityReference
            self.reputationEntityType = reputationEntityType
            self.reputationManagementPolicy = reputationManagementPolicy
            self.customerManagedStatus = customerManagedStatus
            self.awsSesManagedStatus = awsSesManagedStatus
            self.sendingStatusAggregate = sendingStatusAggregate
            self.reputationImpact = reputationImpact
        }
    }
}

extension Amazon.SES.ReputationEntity.SendingStatusAggregate {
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

extension Amazon.SES.ReputationEntity.ReputationImpact {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOW": .low
            case "HIGH": .high
            case "NONE": .none
            case "MEDIUM": .medium
            case "CRITICAL": .critical
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .low: "LOW"
        case .high: "HIGH"
        case .none: "NONE"
        case .medium: "MEDIUM"
        case .critical: "CRITICAL"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.ReputationEntity {
    public enum SendingStatusAggregate: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case reinstated
        case disabled
        case other(String)
    }
}

extension Amazon.SES.ReputationEntity {
    public enum ReputationImpact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case none
        case medium
        case critical
        case other(String)
    }
}
