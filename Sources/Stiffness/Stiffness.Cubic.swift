extension Stiffness {
    public enum Cubic {}
}

extension Stiffness.Cubic: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -2, mass: 1, time: -2) }
}

extension Stiffness.Cubic {
    public typealias Value<Scalar> = Tagged<Stiffness.Cubic, Scalar>
}
