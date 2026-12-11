extension Density {
    public enum Surface {}
}

extension Density.Surface: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension(length: -2, mass: 1) }
}

extension Density.Surface {
    public typealias Value<Scalar> = Tagged<Density.Surface, Scalar>
}
