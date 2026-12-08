///|
/// Interface defining a dynamic string type.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString>
/// java: androidx.wear.protolayout.expression.DynamicBuilders$DynamicString
pub struct DynamicBuilders_DynamicString(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicString with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicString with fn from_jobject(
  obj,
) {
  DynamicBuilders_DynamicString(obj)
}

///|
pub impl @JniRuntime.JavaObject for DynamicBuilders_DynamicString with fn static_class_name() {
  Some(b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString")
}

///|
pub impl Eq for DynamicBuilders_DynamicString with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for DynamicBuilders_DynamicString with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for DynamicBuilders_DynamicString with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend DynamicBuilders_DynamicString with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend DynamicBuilders_DynamicString with Eq::{equal, not_equal}

///|
pub extend DynamicBuilders_DynamicString with Hash::{hash_combine, hash}

///|
pub extend DynamicBuilders_DynamicString with Show::{output, to_string}

///|
pub impl @debug.Debug for DynamicBuilders_DynamicString with fn to_repr(self) {
  @debug.Repr::opaque_(
    "DynamicBuilders_DynamicString",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend DynamicBuilders_DynamicString with @debug.Debug::{to_repr}

///|
pub(open) trait IsDynamicBuilders_DynamicString {
  fn as_dynamic_builders_dynamic_string(Self) -> DynamicBuilders_DynamicString
}

///|
pub impl IsDynamicBuilders_DynamicString for DynamicBuilders_DynamicString with fn as_dynamic_builders_dynamic_string(
  self,
) {
  self
}

///|
pub extend DynamicBuilders_DynamicString with IsDynamicBuilders_DynamicString::{
  as_dynamic_builders_dynamic_string,
}

///|
pub impl IsDynamicBuilders_DynamicType for DynamicBuilders_DynamicString with fn as_dynamic_builders_dynamic_type(
  self,
) {
  DynamicBuilders_DynamicType::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicString with IsDynamicBuilders_DynamicType::{
  as_dynamic_builders_dynamic_type,
}

///|
pub impl @JavaLang.IsObject for DynamicBuilders_DynamicString with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend DynamicBuilders_DynamicString with @JavaLang.IsObject::{as_object}

///|
let m_dynamic_builders_dynamic_string__concat : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"concat",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  false,
)

///|
/// Returns a new `DynamicString` that has the result of concatenating this DynamicString} with `other`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#concat(androidx.wear.protolayout.expression.DynamicBuilders.DynamicString)>
pub fn[T : IsDynamicBuilders_DynamicString] DynamicBuilders_DynamicString::concat(
  self : DynamicBuilders_DynamicString,
  other : T,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_string__concat.invoke_obj_obj(
    self.0,
    other.as_dynamic_builders_dynamic_string().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_string__constant : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"constant",
  b"(Ljava/lang/String;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  true,
)

///|
/// Creates a constant-valued `DynamicString`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#constant(java.lang.String)>
pub fn DynamicBuilders_DynamicString::constant(
  constant : String,
) -> DynamicBuilders_DynamicString {
  let args = m_dynamic_builders_dynamic_string__constant.borrow_args(1)
  args.set_string(0, constant)
  let value = m_dynamic_builders_dynamic_string__constant.invoke_static_obj(
    args,
  )
  args.drop_locals()
  m_dynamic_builders_dynamic_string__constant.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_string__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#getFingerprint()>
pub fn DynamicBuilders_DynamicString::fingerprint(
  self : DynamicBuilders_DynamicString,
) -> Fingerprint? {
  let value = m_dynamic_builders_dynamic_string__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) => Some(Fingerprint::from_jobject(obj))
  }
}

///|
let m_dynamic_builders_dynamic_string__from : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"from",
  b"(Landroidx/wear/protolayout/expression/DynamicDataKey;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  true,
)

///|
/// Creates a `DynamicString` that is bound to the value of an item of the State.
/// signature: (Landroidx/wear/protolayout/expression/DynamicDataKey<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;>;)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#from(androidx.wear.protolayout.expression.DynamicDataKey)>
pub fn[T : IsDynamicDataKey] DynamicBuilders_DynamicString::from(
  dynamic_data_key : T,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_string__from.invoke_static_obj_obj(
    dynamic_data_key.as_dynamic_data_key().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_string__from_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"fromByteArray",
  b"([B)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;", true,
)

///|
/// Creates a `DynamicString` from a byte array generated by #toDynamicStringByteArray()}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#fromByteArray(byte[])>
pub fn DynamicBuilders_DynamicString::from_byte_array(
  byte_array : @JniRuntime.JByteArray,
) -> DynamicBuilders_DynamicString {
  let value = m_dynamic_builders_dynamic_string__from_byte_array.invoke_static_obj_obj(
    byte_array.as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_string__from_byte_array_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"fromByteArray",
  b"([BII)Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;",
  true,
)

///|
/// Creates a `DynamicString` from the provided byte array at the provided offset and length, that was generated by one of the `#toDynamicStringByteArray` overloads.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#fromByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicString::from_byte_array_int_int(
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> DynamicBuilders_DynamicString {
  let args = m_dynamic_builders_dynamic_string__from_byte_array_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_string__from_byte_array_int_int.invoke_static_obj(
    args,
  )
  m_dynamic_builders_dynamic_string__from_byte_array_int_int.release_args()
  @JniRuntime.keepalive(held0)
  match value {
    None => {
      @JniRuntime.abort_null()
      DynamicBuilders_DynamicString::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => DynamicBuilders_DynamicString::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_string__on_condition : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"onCondition",
  b"(Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope;",
  true,
)

///|
/// Creates a `DynamicString` that is bound to the result of a conditional expression.
/// signature: (Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicBool;)Landroidx/wear/protolayout/expression/ConditionScopes$ConditionScope<Landroidx/wear/protolayout/expression/DynamicBuilders$DynamicString;Ljava/lang/String;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#onCondition(androidx.wear.protolayout.expression.DynamicBuilders.DynamicBool)>
pub fn[T : IsDynamicBuilders_DynamicBool] DynamicBuilders_DynamicString::on_condition(
  condition : T,
) -> ConditionScopes_ConditionScope[
  DynamicBuilders_DynamicString,
  @JavaLang.JString,
] {
  let value = m_dynamic_builders_dynamic_string__on_condition.invoke_static_obj_obj(
    condition.as_dynamic_builders_dynamic_bool().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      ConditionScopes_ConditionScope::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ConditionScopes_ConditionScope::from_jobject(obj)
  }
}

///|
let m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"toDynamicStringByteArray",
  b"()[B", false,
)

///|
/// Serializes the `DynamicString` into a new byte array that can later be used with `#fromByteArray(byte[])`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#toDynamicStringByteArray()>
pub fn DynamicBuilders_DynamicString::to_dynamic_string_byte_array(
  self : DynamicBuilders_DynamicString,
) -> @JniRuntime.JByteArray {
  let value = m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array.invoke_obj_0(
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
let m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array_array_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"toDynamicStringByteArray",
  b"([B)I", false,
)

///|
/// Serializes the `DynamicString` into the provided byte array, returning the amount of bytes written, that can later be used with `DynamicString.fromByteArray(` byteArray, 0, bytesWritten)}.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#toDynamicStringByteArray(byte[])>
pub fn DynamicBuilders_DynamicString::to_dynamic_string_byte_array_array_byte(
  self : DynamicBuilders_DynamicString,
  byte_array : @JniRuntime.JByteArray,
) -> Int32 {
  let value = m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array_array_byte.invoke_i32_obj(
    self.0,
    byte_array.as_jobject(),
  )
  value
}

///|
let m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array_array_byte_int_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"toDynamicStringByteArray",
  b"([BII)I", false,
)

///|
/// Serializes the `DynamicString` into the provided byte array, returning the amount of bytes written, limited by the provided offset and length, that can later be used with `DynamicString.fromByteArray(byteArray, offset, b`.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#toDynamicStringByteArray(byte[],%20int,%20int)>
pub fn DynamicBuilders_DynamicString::to_dynamic_string_byte_array_array_byte_int_int(
  self : DynamicBuilders_DynamicString,
  byte_array : @JniRuntime.JByteArray,
  offset : Int32,
  length : Int32,
) -> Int32 {
  let args = m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array_array_byte_int_int.borrow_args(
    3,
  )
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  args.set_i32(1, offset)
  args.set_i32(2, length)
  let value = m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array_array_byte_int_int.invoke_i32(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_string__to_dynamic_string_byte_array_array_byte_int_int.release_args()
  @JniRuntime.keepalive(held0)
  value
}

///|
let m_dynamic_builders_dynamic_string__to_dynamic_string_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"toDynamicStringProto",
  b"()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicString;", false,
)

///|
/// Get the protocol buffer representation of this object, without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#toDynamicStringProto()>
pub fn DynamicBuilders_DynamicString::to_dynamic_string_proto(
  self : DynamicBuilders_DynamicString,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString {
  let value = m_dynamic_builders_dynamic_string__to_dynamic_string_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString::from_jobject(
        obj,
      )
  }
}

///|
let m_dynamic_builders_dynamic_string__to_dynamic_string_proto_bool : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString", b"toDynamicStringProto",
  b"(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicString;",
  false,
)

///|
/// Get the protocol buffer representation of this object, with or without fingerprint.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/expression/DynamicBuilders.DynamicString#toDynamicStringProto(boolean)>
pub fn DynamicBuilders_DynamicString::to_dynamic_string_proto_bool(
  self : DynamicBuilders_DynamicString,
  with_fingerprint : Bool,
) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString {
  let args = m_dynamic_builders_dynamic_string__to_dynamic_string_proto_bool.borrow_args(
    1,
  )
  args.set_bool(0, with_fingerprint)
  let value = m_dynamic_builders_dynamic_string__to_dynamic_string_proto_bool.invoke_obj(
    self.0,
    args,
  )
  m_dynamic_builders_dynamic_string__to_dynamic_string_proto_bool.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] DynamicBuilders_DynamicString::cast(
  obj : T,
) -> DynamicBuilders_DynamicString? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.expression.DynamicBuilders$DynamicString`.
pub fn DynamicBuilders_DynamicString::implement(
  to_dynamic_string_proto~ : () -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString raise?,
  to_dynamic_string_proto_bool~ : (Bool) -> @AndroidxWearProtolayoutExpressionProto.DynamicProto_DynamicString raise?,
  fingerprint? : () -> Fingerprint? raise?,
) -> DynamicBuilders_DynamicString raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/expression/DynamicBuilders$DynamicString"],
    (__sig, __args) => {
      if __sig ==
        "toDynamicStringProto()Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicString;" {
        Some(to_dynamic_string_proto().as_jobject())
      } else if __sig ==
        "toDynamicStringProto(Z)Landroidx/wear/protolayout/expression/proto/DynamicProto$DynamicString;" &&
        __args.length() >= 1 {
        let __a0 = @JniRuntime.unbox_bool(__args[0])
        Some(to_dynamic_string_proto_bool(__a0).as_jobject())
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
  DynamicBuilders_DynamicString::from_jobject(__proxy)
}
