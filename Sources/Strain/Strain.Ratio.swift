extension Strain {
    @frozen public enum Ratio {}
}

extension Strain.Ratio: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Strain.Ratio {
    public typealias Value<Scalar> = Tagged<Strain.Ratio, Scalar>
}
