import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InboxPlacementTrackingOption: Hashable, Sendable, JSON.Coded {
        @Named("Global")
        public var global: Bool?
        @Named("TrackedIsps")
        public var trackedIsps: [String]?

        public init(global: Bool? = nil, trackedIsps: [String]? = nil) {
            self.global = global
            self.trackedIsps = trackedIsps
        }
    }
}
