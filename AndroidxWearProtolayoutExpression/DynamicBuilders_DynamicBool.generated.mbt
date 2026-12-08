///|
/// Interface defining a dynamic boolean type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicBool
pub struct DynamicBuilders_DynamicBool(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicBool with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicBool with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicBool(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicBool with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool")
}

///|
pub impl Eq for DynamicBuilders_DynamicBool with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicBool with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicBool with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicBool with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicBool with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicBool with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicBool with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicBool with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicBool",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicBool with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicBool {
  fn as_dynamic_builders_dynamic_bool(Self) -> DynamicBuilders_DynamicBool
}

///|
pub impl IsDynamicBuilders_DynamicBool for DynamicBuilders_DynamicBool with fn as_dynamic_builders_dynamic_bool(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicBool with IsDynamicBuilders_DynamicBool::{
  as_dynamic_builders_dynamic_bool,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicBool with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicBool with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicBool with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicBool with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_bool__and_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"and", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if this `DynamicBool` and `input` are both true, otherwise it is false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#and(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicBool::and_(
  self : DynamicBuilders_DynamicBool,
  input : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__and_.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__constant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"constant",
  b"(Z)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;", true,
)

///|
/// Creates a constant-valued `DynamicBool`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#constant(boolean)>
pub fn DynamicBuilders_DynamicBool::constant(
  constant : Bool,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_bool__constant.borrow_args(1)
  args.set_bool(0, constant)
  let value = m_dynamic_builders_dynamic_bool__constant.invoke_static_obj(args)
  m_dynamic_builders_dynamic_bool__constant.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__eq : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"eq", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicBool` and `other` are equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#eq(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicBool::eq(
  self : DynamicBuilders_DynamicBool,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__eq.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#getFingerprint()>
pub fn DynamicBuilders_DynamicBool::fingerprint(
  self : DynamicBuilders_DynamicBool,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_bool__fingerprint.invoke_obj_0(self.0)
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_bool__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"from", b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  true,
)

///|
/// Creates a `DynamicBool` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicBool::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;", true,
)

///|
/// Creates a `DynamicBool` from a byte array generated by #toDynamicBoolByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicBool::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;", true,
)

///|
/// Creates a `DynamicBool` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicBoolByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicBool::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicBool {
  let args = m_dynamic_builders_dynamic_bool__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_bool__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_bool__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__ne : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"ne", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if the value of this `DynamicBool` and `other` are not equal, otherwise it's false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#ne(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicBool::ne(
  self : DynamicBuilders_DynamicBool,
  other : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__ne.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__negate : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"negate",
  b"()Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;", false,
)

///|
/// Returns a `DynamicBool` that has the opposite value of this `DynamicBool`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#negate()>
pub fn DynamicBuilders_DynamicBool::negate(
  self : DynamicBuilders_DynamicBool,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__negate.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__or_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"or", b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;",
  false,
)

///|
/// Returns a `DynamicBool` that is true if this `DynamicBool` or `input` are true, otherwise it is false.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#or(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicBool::or_(
  self : DynamicBuilders_DynamicBool,
  input : T,
) -> DynamicBuilders_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__or_.invoke_obj_obj(
    self.0,
    input.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicBool::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicBool::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"toDynamicBoolByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicBool` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#toDynamicBoolByteArray()>
pub fn DynamicBuilders_DynamicBool::to_dynamic_bool_byte_array(
  self : DynamicBuilders_DynamicBool,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JniRuntime.JByteArray::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JniRuntime.JByteArray::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"toDynamicBoolByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicBool` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicBool.fromByteArray(byteArray, 0,` bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#toDynamicBoolByteArray(byte[])>
pub fn DynamicBuilders_DynamicBool::to_dynamic_bool_byte_array_array_byte(
  self : DynamicBuilders_DynamicBool,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"toDynamicBoolByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicBool` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicBool.fromByteArray(byteArray, offset, bytes`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#toDynamicBoolByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicBool::to_dynamic_bool_byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicBool,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_bool__to_dynamic_bool_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_bool__to_dynamic_bool_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"toDynamicBoolProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool;", false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#toDynamicBoolProto()>
pub fn DynamicBuilders_DynamicBool::to_dynamic_bool_proto(
  self : DynamicBuilders_DynamicBool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool {
  let value = m_dynamic_builders_dynamic_bool__to_dynamic_bool_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_bool__to_dynamic_bool_proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool", b"toDynamicBoolProto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool;", false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicBool#toDynamicBoolProto(boolean)>
pub fn DynamicBuilders_DynamicBool::to_dynamic_bool_proto_bool(
  self : DynamicBuilders_DynamicBool,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool {
  let args = m_dynamic_builders_dynamic_bool__to_dynamic_bool_proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_bool__to_dynamic_bool_proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_bool__to_dynamic_bool_proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicBool::cast(
  obj : T,
) -> DynamicBuilders_DynamicBool? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicBool`.
pub fn DynamicBuilders_DynamicBool::implement(
  to_dynamic_bool_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool raise?,
  to_dynamic_bool_proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicBool raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicBool raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicBool"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicBoolProto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool;" {
        Some(to_dynamic_bool_proto().as_jobject())
      } else if __sig ==
        "toDynamicBoolProto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicBool;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_bool_proto_bool(__a0).as_jobject())
      } else if __sig ==
        "getFingerprint()Landroidx/wear/protolayout/expression/Fingerprint;" {
        match fingerprint {
          None => None
          Some(__cb) =>
            match __cb() {
              None => None
              Some(__v) => Some(__v.as_jobject())
            }
        }
      } else {
        None
      }
    },
  )
  DynamicBuilders_DynamicBool::from_jobject(__proxy)
}
