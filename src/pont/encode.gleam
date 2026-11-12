import pont/serialize

/// A type alias for an encoder that can encode values of type `t`.
pub type Encoder(t) =
  serialize.Encoder(t)

/// Directly encode a value using the given encoder to a dynamic value.
pub const encode = serialize.encode_with_encoder

/// Directly encode a value using the given encoder to JSON.
pub const encode_json = serialize.encode_json_with_encoder

/// Directly encode a value using the given encoder to YAML.
pub const encode_yaml = serialize.encode_yaml_with_encoder

/// Transform the encoder with the given `mapper` function.
pub fn map(encoder: Encoder(a), mapper: fn(b) -> a) -> Encoder(b) {
  serialize.Encoder(..encoder, encoder: fn(b) { encoder.encoder(mapper(b)) })
}
