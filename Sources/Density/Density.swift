public enum Density {}

extension Density: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -3, mass: 1) }
}

extension Density {
    public typealias Value<Scalar> = Tagged<Density, Scalar>
}
