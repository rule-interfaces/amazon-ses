import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DailyVolume: Hashable, Sendable, JSON.Coded {
        @Named("StartDate")
        public var startDate: Double?
        @Named("VolumeStatistics")
        public var volumeStatistics: Amazon.SES.VolumeStatistics?
        @Named("DomainIspPlacements")
        public var domainIspPlacements: [Amazon.SES.DomainIspPlacement]?

        public init(startDate: Double? = nil, volumeStatistics: Amazon.SES.VolumeStatistics? = nil, domainIspPlacements: [Amazon.SES.DomainIspPlacement]? = nil) {
            self.startDate = startDate
            self.volumeStatistics = volumeStatistics
            self.domainIspPlacements = domainIspPlacements
        }
    }
}
