import gleam/option.{type Option, None, Some}
import pont/value

/// The format of a specification, describing how a value should be represented.
/// Use `CustomFormat` for specifying a custom format not covered by the predefined formats.
pub type Format {
  DateFormat
  DatetimeFormat
  I32Format
  I64Format
  F32Format
  F64Format
  PasswordFormat
  ByteFormat
  BinaryFormat
  CustomFormat(format: String)
}

/// The specification of a value, describing its type, format, and constraints.
pub type Spec {
  String(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    enum_variants: List(String),
    pattern: Option(String),
  )
  Integer(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    min: Option(Int),
    max: Option(Int),
  )
  Float(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    min: Option(Float),
    max: Option(Float),
  )
  Boolean(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
  )
  Null(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
  )
  Array(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    of: Spec,
  )
  Option(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    of: Spec,
  )
  Object(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    fields: List(ObjectField),
  )
  Union(
    format: Option(Format),
    default: Option(value.Value),
    example: List(value.Value),
    variants: List(Spec),
  )
}

/// The specification of an object field, including its name, type, and whether it is required.
pub type ObjectField {
  ObjectField(name: String, spec: Spec, required: Bool)
}

// ––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––– //
//                                          Primitives                                           //
// ––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––– //

/// Constructs a `Spec` representing a null value.
pub fn null() -> Spec {
  Null(format: None, default: None, example: [])
}

/// Constructs a `Spec` representing a string value.
pub fn string() -> Spec {
  String(
    format: None,
    default: None,
    example: [],
    enum_variants: [],
    pattern: None,
  )
}

/// Constructs a `Spec` representing a string value with the given enum variants.
pub fn string_enum(variants: List(String)) -> Spec {
  String(
    format: None,
    default: None,
    example: [],
    enum_variants: variants,
    pattern: None,
  )
}

/// Constructs a `Spec` representing a boolean value.
pub fn bool() -> Spec {
  Boolean(format: None, default: None, example: [])
}

/// Constructs a `Spec` representing an integer value.
pub fn int() -> Spec {
  Integer(format: None, default: None, example: [], min: None, max: None)
}

/// Constructs a `Spec` representing an integer value within the given range.
pub fn int_within(min: Int, max: Int) -> Spec {
  Integer(
    format: None,
    default: None,
    example: [],
    min: Some(min),
    max: Some(max),
  )
}

/// Constructs a `Spec` representing a float value.
pub fn float() -> Spec {
  Float(format: None, default: None, example: [], min: None, max: None)
}

/// Constructs a `Spec` representing a float value within the given range.
pub fn float_within(min: Float, max: Float) -> Spec {
  Float(
    format: None,
    default: None,
    example: [],
    min: Some(min),
    max: Some(max),
  )
}

/// Constructs a `Spec` representing an array of the given element type.
pub fn array(of: Spec) -> Spec {
  Array(format: None, default: None, example: [], of: of)
}

/// Constructs a `Spec` representing an optional value of the given type.
pub fn option(of: Spec) -> Spec {
  Option(format: None, default: None, example: [], of: of)
}

/// Constructs a `Spec` representing an object with the given fields.
pub fn object(fields: List(ObjectField)) -> Spec {
  Object(format: None, default: None, example: [], fields: fields)
}

/// Constructs a `Spec` representing a union of the given variants.
pub fn union(variants: List(Spec)) -> Spec {
  Union(format: None, default: None, example: [], variants: variants)
}

// ––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––– //
//                                           Modifiers                                           //
// ––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––– //

/// Sets the format of the given `Spec`.
pub fn with_format(spec: Spec, format: Format) -> Spec {
  case spec {
    String(..) -> String(..spec, format: Some(format))
    Integer(..) -> Integer(..spec, format: Some(format))
    Float(..) -> Float(..spec, format: Some(format))
    Boolean(..) -> Boolean(..spec, format: Some(format))
    Null(..) -> Null(..spec, format: Some(format))
    Array(..) -> Array(..spec, format: Some(format))
    Option(..) -> Option(..spec, format: Some(format))
    Object(..) -> Object(..spec, format: Some(format))
    Union(..) -> Union(..spec, format: Some(format))
  }
}

/// Sets the default value of the given `Spec`.
pub fn with_default(spec: Spec, default: value.Value) -> Spec {
  case spec {
    String(..) -> String(..spec, default: Some(default))
    Integer(..) -> Integer(..spec, default: Some(default))
    Float(..) -> Float(..spec, default: Some(default))
    Boolean(..) -> Boolean(..spec, default: Some(default))
    Null(..) -> Null(..spec, default: Some(default))
    Array(..) -> Array(..spec, default: Some(default))
    Option(..) -> Option(..spec, default: Some(default))
    Object(..) -> Object(..spec, default: Some(default))
    Union(..) -> Union(..spec, default: Some(default))
  }
}
