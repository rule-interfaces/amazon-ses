import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Recommendation: Hashable, Sendable, JSON.Coded {
        @Named("ResourceArn")
        public var resourceArn: String?
        @Named("Type")
        public var type: Amazon.SES.Recommendation.TypeValue?
        @Named("Description")
        public var description: String?
        @Named("Status")
        public var status: Amazon.SES.Recommendation.Status?
        @Named("CreatedTimestamp")
        public var createdTimestamp: Double?
        @Named("LastUpdatedTimestamp")
        public var lastUpdatedTimestamp: Double?
        @Named("Impact")
        public var impact: Amazon.SES.Recommendation.Impact?
        @Named("RecommendationId")
        public var recommendationId: String?
        @Named("Title")
        public var title: String?
        @Named("Vital")
        public var vital: Amazon.SES.Recommendation.Vital?

        public init(
            resourceArn: String? = nil,
            type: Amazon.SES.Recommendation.TypeValue? = nil,
            description: String? = nil,
            status: Amazon.SES.Recommendation.Status? = nil,
            createdTimestamp: Double? = nil,
            lastUpdatedTimestamp: Double? = nil,
            impact: Amazon.SES.Recommendation.Impact? = nil,
            recommendationId: String? = nil,
            title: String? = nil,
            vital: Amazon.SES.Recommendation.Vital? = nil
        ) {
            self.resourceArn = resourceArn
            self.type = type
            self.description = description
            self.status = status
            self.createdTimestamp = createdTimestamp
            self.lastUpdatedTimestamp = lastUpdatedTimestamp
            self.impact = impact
            self.recommendationId = recommendationId
            self.title = title
            self.vital = vital
        }
    }
}

extension Amazon.SES.Recommendation.TypeValue {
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

extension Amazon.SES.Recommendation.Status {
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

extension Amazon.SES.Recommendation.Impact {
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

extension Amazon.SES.Recommendation.Vital {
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

extension Amazon.SES.Recommendation {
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

extension Amazon.SES.Recommendation {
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

extension Amazon.SES.Recommendation {
    public enum Impact: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case low
        case high
        case none
        case medium
        case critical
        case other(String)
    }
}

extension Amazon.SES.Recommendation {
    public enum Vital: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case readiness
        case delivery
        case engagement
        case other(String)
    }
}
