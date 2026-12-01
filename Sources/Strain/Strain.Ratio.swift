extension Strain {
    /// Poisson's ratio: how much a material narrows as it stretches, stored in one (a pure number).
    public enum Ratio {}
}

extension Strain.Ratio: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Strain.Ratio {
    /// An amount of Poisson's ratio, its scalar in one (a pure number).
    public typealias Value<Scalar> = Tagged<Strain.Ratio, Scalar>
}
