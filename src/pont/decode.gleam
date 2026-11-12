import pont/serialize

/// A type alias for a decoder that can decode values of type `t`.
pub type Decoder(t) =
  serialize.Decoder(t)

/// Decodes a dynamic value using the given decoder.
pub const decode = serialize.decode_with_decoder

/// Decodes a JSON string using the given decoder.
pub const decode_json = serialize.decode_json_with_decoder

/// Decodes a YAML string using the given decoder.
pub const decode_yaml = serialize.decode_yaml_with_decoder
