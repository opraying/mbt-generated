///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder>
/// java: androidx.work.Data$Builder
pub struct Data_Builder(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for Data_Builder with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for Data_Builder with fn from_jobject(obj) {
  Data_Builder(obj)
}

///|
pub impl @JniRuntime.JavaObject for Data_Builder with fn static_class_name() {
  Some(b"androidx/work/Data$Builder")
}

///|
pub impl Eq for Data_Builder with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for Data_Builder with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for Data_Builder with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend Data_Builder with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend Data_Builder with Eq::{equal, not_equal}

///|
pub extend Data_Builder with Hash::{hash_combine, hash}

///|
pub extend Data_Builder with Show::{output, to_string}

///|
pub impl @debug.Debug for Data_Builder with fn to_repr(self) {
  @debug.Repr::opaque_("Data_Builder", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend Data_Builder with @debug.Debug::{to_repr}

///|
pub(open) trait IsData_Builder {
  fn as_data_builder(Self) -> Data_Builder
}

///|
pub impl IsData_Builder for Data_Builder with fn as_data_builder(self) {
  self
}

///|
pub extend Data_Builder with IsData_Builder::{as_data_builder}

///|
pub impl @JavaLang.IsObject for Data_Builder with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend Data_Builder with @JavaLang.IsObject::{as_object}

///|
let m_data_builder__build : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"build", b"()Landroidx/work/Data;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#build()>
pub fn Data_Builder::build(self : Data_Builder) -> Data {
  let value = m_data_builder__build.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data::from_jobject(obj)
  }
}

///|
let m_data_builder__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#Builder()>
pub fn Data_Builder::new() -> Data_Builder {
  let made = m_data_builder__new.invoke_new_0()
  match made {
    Some(obj) => Data_Builder::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_data_builder__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"put", b"(Ljava/lang/String;Ljava/lang/Object;)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#put(java.lang.String,%20java.lang.Object)>
pub fn[T : @JavaLang.IsObject] Data_Builder::put(
  self : Data_Builder,
  key : String,
  value : T?,
) -> Data_Builder {
  let args = m_data_builder__put.borrow_args(2)
  args.set_string(0, key)
  let held1 = match value {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  args.set_obj(1, held1)
  let value = m_data_builder__put.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putAll", b"(Landroidx/work/Data;)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putAll(androidx.work.Data)>
pub fn[T : IsData] Data_Builder::put_all(
  self : Data_Builder,
  data : T,
) -> Data_Builder {
  let value = m_data_builder__put_all.invoke_obj_obj(
    self.0,
    data.as_data().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_all_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putAll", b"(Ljava/util/Map;)Landroidx/work/Data$Builder;",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;+Ljava/lang/Object;>;)Landroidx/work/Data$Builder;
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putAll(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] Data_Builder::put_all_map(
  self : Data_Builder,
  values : T,
) -> Data_Builder {
  let value = m_data_builder__put_all_map.invoke_obj_obj(
    self.0,
    values.as_map().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_boolean : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putBoolean", b"(Ljava/lang/String;Z)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putBoolean(java.lang.String,%20boolean)>
pub fn Data_Builder::put_boolean(
  self : Data_Builder,
  key : String,
  value : Bool,
) -> Data_Builder {
  let args = m_data_builder__put_boolean.borrow_args(2)
  args.set_string(0, key)
  args.set_bool(1, value)
  let value = m_data_builder__put_boolean.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_boolean.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_boolean_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putBooleanArray", b"(Ljava/lang/String;[Z)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putBooleanArray(java.lang.String,%20boolean[])>
pub fn Data_Builder::put_boolean_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JBooleanArray,
) -> Data_Builder {
  let args = m_data_builder__put_boolean_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_boolean_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_boolean_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_byte : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putByte", b"(Ljava/lang/String;B)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putByte(java.lang.String,%20byte)>
pub fn Data_Builder::put_byte(
  self : Data_Builder,
  key : String,
  value : Byte,
) -> Data_Builder {
  let args = m_data_builder__put_byte.borrow_args(2)
  args.set_string(0, key)
  args.set_byte(1, value)
  let value = m_data_builder__put_byte.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_byte.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_byte_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putByteArray", b"(Ljava/lang/String;[B)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putByteArray(java.lang.String,%20byte[])>
pub fn Data_Builder::put_byte_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JByteArray,
) -> Data_Builder {
  let args = m_data_builder__put_byte_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_byte_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_byte_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_double : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putDouble", b"(Ljava/lang/String;D)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putDouble(java.lang.String,%20double)>
pub fn Data_Builder::put_double(
  self : Data_Builder,
  key : String,
  value : Double,
) -> Data_Builder {
  let args = m_data_builder__put_double.borrow_args(2)
  args.set_string(0, key)
  args.set_f64(1, value)
  let value = m_data_builder__put_double.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_double.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_double_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putDoubleArray", b"(Ljava/lang/String;[D)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putDoubleArray(java.lang.String,%20double[])>
pub fn Data_Builder::put_double_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JDoubleArray,
) -> Data_Builder {
  let args = m_data_builder__put_double_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_double_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_double_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_float : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putFloat", b"(Ljava/lang/String;F)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putFloat(java.lang.String,%20float)>
pub fn Data_Builder::put_float(
  self : Data_Builder,
  key : String,
  value : Float,
) -> Data_Builder {
  let args = m_data_builder__put_float.borrow_args(2)
  args.set_string(0, key)
  args.set_f32(1, value)
  let value = m_data_builder__put_float.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_float.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_float_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putFloatArray", b"(Ljava/lang/String;[F)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putFloatArray(java.lang.String,%20float[])>
pub fn Data_Builder::put_float_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JFloatArray,
) -> Data_Builder {
  let args = m_data_builder__put_float_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_float_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_float_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_int : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putInt", b"(Ljava/lang/String;I)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putInt(java.lang.String,%20int)>
pub fn Data_Builder::put_int(
  self : Data_Builder,
  key : String,
  value : Int32,
) -> Data_Builder {
  let args = m_data_builder__put_int.borrow_args(2)
  args.set_string(0, key)
  args.set_i32(1, value)
  let value = m_data_builder__put_int.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_int.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_int_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putIntArray", b"(Ljava/lang/String;[I)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putIntArray(java.lang.String,%20int[])>
pub fn Data_Builder::put_int_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JIntArray,
) -> Data_Builder {
  let args = m_data_builder__put_int_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_int_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_int_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_long : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putLong", b"(Ljava/lang/String;J)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putLong(java.lang.String,%20long)>
pub fn Data_Builder::put_long(
  self : Data_Builder,
  key : String,
  value : Int64,
) -> Data_Builder {
  let args = m_data_builder__put_long.borrow_args(2)
  args.set_string(0, key)
  args.set_i64(1, value)
  let value = m_data_builder__put_long.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_long.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_long_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putLongArray", b"(Ljava/lang/String;[J)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putLongArray(java.lang.String,%20long[])>
pub fn Data_Builder::put_long_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JLongArray,
) -> Data_Builder {
  let args = m_data_builder__put_long_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_long_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_long_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_string : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putString", b"(Ljava/lang/String;Ljava/lang/String;)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putString(java.lang.String,%20java.lang.String)>
pub fn Data_Builder::put_string(
  self : Data_Builder,
  key : String,
  value : String?,
) -> Data_Builder {
  let args = m_data_builder__put_string.borrow_args(2)
  args.set_string(0, key)
  args.set_string_opt(1, value)
  let value = m_data_builder__put_string.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_string.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
let m_data_builder__put_string_array : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/work/Data$Builder", b"putStringArray", b"(Ljava/lang/String;[Ljava/lang/String;)Landroidx/work/Data$Builder;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/work/Data.Builder#putStringArray(java.lang.String,%20java.lang.String[])>
pub fn Data_Builder::put_string_array(
  self : Data_Builder,
  key : String,
  value : @JniRuntime.JObjectArray[@JavaLang.JString],
) -> Data_Builder {
  let args = m_data_builder__put_string_array.borrow_args(2)
  args.set_string(0, key)
  let held1 = value.as_jobject()
  args.set_obj(1, held1)
  let value = m_data_builder__put_string_array.invoke_obj(self.0, args)
  args.drop_locals()
  m_data_builder__put_string_array.release_args()
  @JniRuntime.keepalive(held1)
  match value {
    None => {
      @JniRuntime.abort_null()
      Data_Builder::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => Data_Builder::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] Data_Builder::cast(obj : T) -> Data_Builder? {
  @JniRuntime.cast(obj.as_jobject())
}
