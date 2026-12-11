@frozen public enum Strain {}

extension Strain: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Strain {
    public typealias Value<Scalar> = Tagged<Strain, Scalar>
}
