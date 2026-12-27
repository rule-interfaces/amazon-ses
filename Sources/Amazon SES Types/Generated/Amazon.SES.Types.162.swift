import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationEvent: Hashable, Sendable, JSON.Coded {
        @Named("EventId")
        public var eventId: String
        @Named("Type")
        public var type: Amazon.SES.RecommendationEvent.TypeValue
        @Named("Timestamp")
        public var timestamp: Double
        @Named("Description")
        public var description: String
        @Named("Metadata")
        public var metadata: [String: [String]]?

        public init(eventId: String, type: Amazon.SES.RecommendationEvent.TypeValue, timestamp: Double, description: String, metadata: [String: [String]]? = nil) {
            self.eventId = eventId
            self.type = type
            self.timestamp = timestamp
            self.description = description
            self.metadata = metadata
        }
    }
}

extension Amazon.SES.RecommendationEvent.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "EVIDENCE": .evidence
            case "ACTION": .action
            case "OUTCOME": .outcome
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .evidence: "EVIDENCE"
        case .action: "ACTION"
        case .outcome: "OUTCOME"
        case .other(let value): value
        }
    }
}

extension Amazon.SES.RecommendationEvent {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case evidence
        case action
        case outcome
        case other(String)
    }
}

extension Amazon.SES.RecommendationEvent: Swift.CustomReflectable {
    public var customMirror: Swift.Mirror {
        Swift.Mirror(
            self,
            children: [
                "eventId": eventId as Any,
                "type": type as Any,
                "timestamp": timestamp as Any,
                "description": description as Any,
                "metadata": metadata.map { _ in "hidden" } as Any,
            ],
            displayStyle: .struct
        )
    }
}
