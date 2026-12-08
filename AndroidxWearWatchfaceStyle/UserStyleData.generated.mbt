///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData>
/// java: androidx.wear.watchface.style.UserStyleData
pub struct UserStyleData(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleData with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleData with fn from_jobject(obj) {
  UserStyleData(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleData with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleData")
}

///|
pub impl Eq for UserStyleData with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleData with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleData with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleData with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleData with Eq::{equal, not_equal}

///|
pub extend UserStyleData with Hash::{hash_combine, hash}

///|
pub extend UserStyleData with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleData with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleData",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleData with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleData {
  fn as_user_style_data(Self) -> UserStyleData
}

///|
pub impl IsUserStyleData for UserStyleData with fn as_user_style_data(self) {
  self
}

///|
pub extend UserStyleData with IsUserStyleData::{as_user_style_data}

///|
pub impl @JavaLang.IsObject for UserStyleData with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleData with @JavaLang.IsObject::{as_object}

///|
let m_user_style_data__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleData::equals(
  self : UserStyleData,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_data__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style_data__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#hashCode()>
pub fn UserStyleData::hash_code(self : UserStyleData) -> Int32 {
  let value = m_user_style_data__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_data__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"<init>", b"(Landroidx/wear/watchface/style/data/UserStyleWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#UserStyleData(androidx.wear.watchface.style.data.UserStyleWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsUserStyleWireFormat] UserStyleData::new(
  user_style : T,
) -> UserStyleData {
  let made = m_user_style_data__new.invoke_new_obj(
    user_style.as_user_style_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_data__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"<init>", b"(Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/util/Map<Ljava/lang/String;[B>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#UserStyleData(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] UserStyleData::new_map(
  user_style_map : T,
) -> UserStyleData {
  let made = m_user_style_data__new_map.invoke_new_obj(
    user_style_map.as_map().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleData::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleData::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_data__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#toString()>
pub fn UserStyleData::to_string_(self : UserStyleData) -> String {
  let value = m_user_style_data__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_data__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/UserStyleWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#toWireFormat()>
pub fn UserStyleData::to_wire_format(
  self : UserStyleData,
) -> @AndroidxWearWatchfaceStyleData.UserStyleWireFormat {
  let value = m_user_style_data__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.UserStyleWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.UserStyleWireFormat::from_jobject(obj)
  }
}

///|
let m_user_style_data__user_style_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleData", b"getUserStyleMap", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/String;[B>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleData#getUserStyleMap()>
pub fn UserStyleData::user_style_map(
  self : UserStyleData,
) -> @JavaUtil.Map[@JavaLang.JString, @JniRuntime.JObject] {
  let value = m_user_style_data__user_style_map.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleData::cast(
  obj : T,
) -> UserStyleData? {
  @JniRuntime.cast(obj.as_jobject())
}
