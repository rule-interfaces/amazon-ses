import Coder_Macros
public import JSON
public import JSON_Macros

extension Amazon.SES {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OverallVolume: Hashable, Sendable, JSON.Coded {
        @Named("VolumeStatistics")
        public var volumeStatistics: Amazon.SES.VolumeStatistics?
        @Named("ReadRatePercent")
        public var readRatePercent: Double?
        @Named("DomainIspPlacements")
        public var domainIspPlacements: [Amazon.SES.DomainIspPlacement]?

        public init(volumeStatistics: Amazon.SES.VolumeStatistics? = nil, readRatePercent: Double? = nil, domainIspPlacements: [Amazon.SES.DomainIspPlacement]? = nil) {
            self.volumeStatistics = volumeStatistics
            self.readRatePercent = readRatePercent
            self.domainIspPlacements = domainIspPlacements
        }
    }
}
