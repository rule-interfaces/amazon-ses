import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationDetails: Hashable, Sendable, JSON.Coded {
        @Named("RecommendationId")
        public var recommendationId: String
        @Named("Status")
        public var status: Amazon.SES.RecommendationDetails.Status
        @Named("Title")
        public var title: String?
        @Named("ResourceArn")
        public var resourceArn: String?
        @Named("Type")
        public var type: Amazon.SES.RecommendationDetails.TypeValue?
        @Named("Description")
        public var description: String?
        @Named("Impact")
        public var impact: Amazon.SES.RecommendationDetails.Impact?
        @Named("Vital")
        public var vital: Amazon.SES.RecommendationDetails.Vital?
        @Named("SuccessCondition")
        public var successCondition: String?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?
        @Named("Action")
        public var action: Amazon.SES.RecommendationAction?

        public init(
            recommendationId: String,
            status: Amazon.SES.RecommendationDetails.Status,
            title: String? = nil,
            resourceArn: String? = nil,
            type: Amazon.SES.RecommendationDetails.TypeValue? = nil,
            description: String? = nil,
            impact: Amazon.SES.RecommendationDetails.Impact? = nil,
            vital: Amazon.SES.RecommendationDetails.Vital? = nil,
            successCondition: String? = nil,
            createdTimestamp: Double? = nil,
            lastUpdatedTimestamp: Double? = nil,
            action: Amazon.SES.RecommendationAction? = nil
        ) {
            self.recommendationId = recommendationId
            self.status = status
            self.title = title
            self.resourceArn = resourceArn
            self.type = type
            self.description = description
            self.impact = impact
            self.vital = vital
            self.successCondition = successCondition
            self.createdTimestamp = createdTimestamp
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
            self.action = action
        }
    }
}

extension Amazon.SES.RecommendationDetails.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DKIM": .dkim
            case "DMARC": .dmarc
            case "SPF": .spf
            case "BIMI": .bimi
            case "COMPLAINT": .complaint
            case "BOUNCE": .bounce
            case "FEEDBACK_3P": .feedback3P
            case "IP_LISTING": .ipListing
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dkim: "DKIM"
        case .dmarc: "DMARC"
        case .spf: "SPF"
        case .bimi: "BIMI"
        case .complaint: "COMPLAINT"
        case .bounce: "BOUNCE"
        case .feedback3P: "FEEDBACK_3P"
        case .ipListing: "IP_LISTING"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationDetails.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPEN": .open
            case "FIXED": .fixed
            case "PENDING_REVIEW": .pendingReview
            case "ACCEPTED": .accepted
            case "REJECTED": .rejected
            case "MONITORING": .monitoring
            case "REVERTED": .reverted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .open: "OPEN"
        case .fixed: "FIXED"
        case .pendingReview: "PENDING_REVIEW"
        case .accepted: "ACCEPTED"
        case .rejected: "REJECTED"
        case .monitoring: "MONITORING"
        case .reverted: "REVERTED"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationDetails.Impact {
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

extension Amazon.SES.RecommendationDetails.Vital {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "READINESS": .readiness
            case "DELIVERY": .delivery
            case "ENGAGEMENT": .engagement
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .readiness: "READINESS"
        case .delivery: "DELIVERY"
        case .engagement: "ENGAGEMENT"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationDetails {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dkim
        case dmarc
        case spf
        case bimi
        case complaint
        case bounce
        case feedback3P
        case ipListing
        case other(String)
    }
}

extension Amazon.SES.RecommendationDetails {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case open
        case fixed
        case pendingReview
        case accepted
        case rejected
        case monitoring
        case reverted
        case other(String)
    }
}

extension Amazon.SES.RecommendationDetails {
    public enum Impact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case none
        case medium
        case critical
        case other(String)
    }
}

extension Amazon.SES.RecommendationDetails {
    public enum Vital: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readiness
        case delivery
        case engagement
        case other(String)
    }
}
