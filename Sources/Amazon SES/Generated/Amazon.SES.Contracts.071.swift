public import Amazon_SES_Types
import Coder_Macros
public import HTTP
public import HTTP_Router_Interface
import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension AmazonSESContracts.API.V2.Email.Reputation.Entities {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CustomerManagedStatus: CustomerManagedStatus.Interface, Sendable {
        public protocol Interface {
            func updateReputationEntityCustomerManagedStatus(
                reputationEntityType: String,
                reputationEntityReference: String,
                _ request: AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus
            ) async throws(Amazon.SES.Failure)
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus: HTTP.Interface {}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.UpdateReputationEntityCustomerManagedStatus: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/email/reputation/entities"
        \.reputationEntityType
        \.reputationEntityReference
        "customer-managed-status"
        HTTP.Body.json(AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus.self)
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus {
    public enum Request {}
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateReputationEntityCustomerManagedStatus: Hashable, Sendable, JSON.Coded {
        @Named("SendingStatus")
        public var sendingStatus: AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus.SendingStatus

        public init(sendingStatus: AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus.SendingStatus) {
            self.sendingStatus = sendingStatus
        }
    }
}

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus.SendingStatus {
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

extension AmazonSESContracts.API.V2.Email.Reputation.Entities.CustomerManagedStatus.Request.UpdateReputationEntityCustomerManagedStatus {
    public enum SendingStatus: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case reinstated
        case disabled
        case other(String)
    }
}
