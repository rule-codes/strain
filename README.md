# strain

Use this package when a value is strain: how much a material stretches, relative to its length. Start from `Strain`, a kind of quantity of swift-quantity, and make an amount with `Strain.amount(_:)`; it is a `Strain.Value<Scalar>`, a `Tagged<Strain, Scalar>`. A length over a length is the plain ratio of swift-quantity, so this package owns no operator; make a strain with `Strain.amount(_:)`.

## Laws

- An amount of strain is stored in one (a pure number), the coherent SI unit, and is laid out exactly as its scalar.
- Its dimension is one, a pure number.
- Amounts of strain add, scale and compare as swift-quantity gives every kind; they never mix with another kind, even one of the same dimension.
