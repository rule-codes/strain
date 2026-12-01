/// Strain: how much a material stretches, relative to its length, stored in one (a pure number).
public enum Strain {}

extension Strain: Quantity.Kind {
    public static var dimension: Quantity.Dimension { Quantity.Dimension() }
}

extension Strain {
    /// An amount of strain, its scalar in one (a pure number).
    public typealias Value<Scalar> = Tagged<Strain, Scalar>
}
