import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchivingOptions: Hashable, Sendable, JSON.Coded {
        @Named("ArchiveArn")
        public var archiveArn: String?

        public init(archiveArn: String? = nil) {
            self.archiveArn = archiveArn
        }
    }
}
