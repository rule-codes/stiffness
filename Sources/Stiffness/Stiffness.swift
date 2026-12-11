public enum Stiffness {}

extension Stiffness: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(mass: 1, time: -2) }
}

extension Stiffness {
    public typealias Value<Scalar> = Tagged<Stiffness, Scalar>
}
