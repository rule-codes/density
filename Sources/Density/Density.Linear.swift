extension Density {
    public enum Linear {}
}

extension Density.Linear: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -1, mass: 1) }
}

extension Density.Linear {
    public typealias Value<Scalar> = Tagged<Density.Linear, Scalar>
}
