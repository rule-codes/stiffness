public import Quantity

extension Tagged::Tagged where Tag == Force, Underlying: FloatingPoint {
    @inlinable
    public static func / (lhs: Self, rhs: Space::Space.Measure<1, Space.Physical>.Value<Underlying>) -> Stiffness.Value<Underlying> {
        Stiffness.amount(lhs.underlying / rhs.underlying)
    }
}
