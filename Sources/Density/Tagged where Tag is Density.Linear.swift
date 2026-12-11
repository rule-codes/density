public import Quantity

extension Tagged::Tagged where Tag == Density.Linear, Underlying: Numeric {
    @inlinable
    public static func * (lhs: Self, rhs: Space::Space.Measure<1, Space.Physical>.Value<Underlying>) -> Mass.Value<Underlying> {
        Mass.amount(lhs.underlying * rhs.underlying)
    }
}
