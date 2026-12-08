///|
/// signature: Ljava/lang/Object;Ljava/util/Map<Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;>;Lkotlin/jvm/internal/markers/KMappedMarker;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle>
/// java: androidx.wear.watchface.style.UserStyle
pub struct UserStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyle with fn from_jobject(obj) {
  UserStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyle")
}

///|
pub impl Eq for UserStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyle with Eq::{equal, not_equal}

///|
pub extend UserStyle with Hash::{hash_combine, hash}

///|
pub extend UserStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyle with fn to_repr(self) {
  @debug.Repr::opaque_("UserStyle", @debug.Repr::literal(self.0.to_string()))
}

///|
pub extend UserStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyle {
  fn as_user_style(Self) -> UserStyle
}

///|
pub impl IsUserStyle for UserStyle with fn as_user_style(self) {
  self
}

///|
pub extend UserStyle with IsUserStyle::{as_user_style}

///|
pub impl @JavaLang.IsObject for UserStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyle with @JavaLang.IsObject::{as_object}

///|
pub impl @JavaUtil.IsMap for UserStyle with fn as_map(self) {
  @JavaUtil.Map::from_jobject(self.0)
}

///|
pub extend UserStyle with @JavaUtil.IsMap::{as_map}

///|
pub impl @KotlinJvmInternalMarkers.IsKMappedMarker for UserStyle with fn as_k_mapped_marker(
  self,
) {
  @KotlinJvmInternalMarkers.KMappedMarker::from_jobject(self.0)
}

///|
pub extend UserStyle with @KotlinJvmInternalMarkers.IsKMappedMarker::{
  as_k_mapped_marker,
}

///|
let f_user_style__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"Companion", b"Landroidx/wear/watchface/style/UserStyle$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#Companion>
pub fn UserStyle::get_companion() -> UserStyle_Companion {
  match f_user_style__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyle_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyle_Companion::from_jobject(obj)
  }
}

///|
let m_user_style__clear : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"clear", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#clear()>
pub fn UserStyle::clear(self : UserStyle) -> Unit {
  m_user_style__clear.invoke_void_0(self.0)
}

///|
let m_user_style__compute : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"compute", b"(Landroidx/wear/watchface/style/UserStyleSetting;Ljava/util/function/BiFunction;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting;Ljava/util/function/BiFunction<-Landroidx/wear/watchface/style/UserStyleSetting;-Landroidx/wear/watchface/style/UserStyleSetting$Option;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)Landroidx/wear/watchface/style/UserStyleSetting$Option;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#compute(androidx.wear.watchface.style.UserStyleSetting,%20java.util.function.BiFunction)>
pub fn[T0 : IsUserStyleSetting, T1 : @JavaUtilFunction.IsBiFunction] UserStyle::compute(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
) -> UserStyleSetting_Option? {
  let value = m_user_style__compute.invoke_obj_obj_obj(
    self.0,
    p0.as_user_style_setting().as_jobject(),
    p1.as_bi_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__compute_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"computeIfAbsent", b"(Landroidx/wear/watchface/style/UserStyleSetting;Ljava/util/function/Function;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting;Ljava/util/function/Function<-Landroidx/wear/watchface/style/UserStyleSetting;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)Landroidx/wear/watchface/style/UserStyleSetting$Option;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#computeIfAbsent(androidx.wear.watchface.style.UserStyleSetting,%20java.util.function.Function)>
pub fn[T0 : IsUserStyleSetting, T1 : @JavaUtilFunction.IsFunction] UserStyle::compute_if_absent(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
) -> UserStyleSetting_Option? {
  let value = m_user_style__compute_if_absent.invoke_obj_obj_obj(
    self.0,
    p0.as_user_style_setting().as_jobject(),
    p1.as_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__compute_if_present : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"computeIfPresent", b"(Landroidx/wear/watchface/style/UserStyleSetting;Ljava/util/function/BiFunction;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting;Ljava/util/function/BiFunction<-Landroidx/wear/watchface/style/UserStyleSetting;-Landroidx/wear/watchface/style/UserStyleSetting$Option;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)Landroidx/wear/watchface/style/UserStyleSetting$Option;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#computeIfPresent(androidx.wear.watchface.style.UserStyleSetting,%20java.util.function.BiFunction)>
pub fn[T0 : IsUserStyleSetting, T1 : @JavaUtilFunction.IsBiFunction] UserStyle::compute_if_present(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
) -> UserStyleSetting_Option? {
  let value = m_user_style__compute_if_present.invoke_obj_obj_obj(
    self.0,
    p0.as_user_style_setting().as_jobject(),
    p1.as_bi_function().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__contains_key : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"containsKey", b"(Landroidx/wear/watchface/style/UserStyleSetting;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#containsKey(androidx.wear.watchface.style.UserStyleSetting)>
pub fn[T : IsUserStyleSetting] UserStyle::contains_key(
  self : UserStyle,
  key : T,
) -> Bool {
  let value = m_user_style__contains_key.invoke_bool_obj(
    self.0,
    key.as_user_style_setting().as_jobject(),
  )
  value
}

///|
let m_user_style__contains_value : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"containsValue", b"(Landroidx/wear/watchface/style/UserStyleSetting$Option;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#containsValue(androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[T : IsUserStyleSetting_Option] UserStyle::contains_value(
  self : UserStyle,
  value : T,
) -> Bool {
  let value = m_user_style__contains_value.invoke_bool_obj(
    self.0,
    value.as_user_style_setting_option().as_jobject(),
  )
  value
}

///|
let m_user_style__entries : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"getEntries", b"()Ljava/util/Set;",
  false,
)

///|
/// signature: ()Ljava/util/Set<Ljava/util/Map$Entry<Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#getEntries()>
pub fn UserStyle::entries(
  self : UserStyle,
) -> @JavaUtil.Set[
  @JavaUtil.Map_Entry[UserStyleSetting, UserStyleSetting_Option],
] {
  let value = m_user_style__entries.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_user_style__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyle::equals(
  self : UserStyle,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"get", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#get(androidx.wear.watchface.style.UserStyleSetting.Id)>
pub fn[T : IsUserStyleSetting_Id] UserStyle::get(
  self : UserStyle,
  setting_id : T,
) -> UserStyleSetting_Option? {
  let value = m_user_style__get.invoke_obj_obj(
    self.0,
    setting_id.as_user_style_setting_id().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__get_user_style_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"get", b"(Landroidx/wear/watchface/style/UserStyleSetting;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#get(androidx.wear.watchface.style.UserStyleSetting)>
pub fn[T : IsUserStyleSetting] UserStyle::get_user_style_setting(
  self : UserStyle,
  key : T,
) -> UserStyleSetting_Option? {
  let value = m_user_style__get_user_style_setting.invoke_obj_obj(
    self.0,
    key.as_user_style_setting().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#hashCode()>
pub fn UserStyle::hash_code(self : UserStyle) -> Int32 {
  let value = m_user_style__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style__is_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"isEmpty", b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#isEmpty()>
pub fn UserStyle::is_empty(self : UserStyle) -> Bool {
  let value = m_user_style__is_empty.invoke_bool_0(self.0)
  value
}

///|
let m_user_style__keys : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"getKeys", b"()Ljava/util/Set;", false,
)

///|
/// signature: ()Ljava/util/Set<Landroidx/wear/watchface/style/UserStyleSetting;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#getKeys()>
pub fn UserStyle::keys(self : UserStyle) -> @JavaUtil.Set[UserStyleSetting] {
  let value = m_user_style__keys.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Set::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Set::from_jobject(obj)
  }
}

///|
let m_user_style__merge : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"merge", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;Ljava/util/function/BiFunction;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// signature: (Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;Ljava/util/function/BiFunction<-Landroidx/wear/watchface/style/UserStyleSetting$Option;-Landroidx/wear/watchface/style/UserStyleSetting$Option;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)Landroidx/wear/watchface/style/UserStyleSetting$Option;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#merge(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option,%20java.util.function.BiFunction)>
pub fn[
  T0 : IsUserStyleSetting,
  T1 : IsUserStyleSetting_Option,
  T2 : @JavaUtilFunction.IsBiFunction,
] UserStyle::merge(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
  p2 : T2,
) -> UserStyleSetting_Option? {
  let args = m_user_style__merge.borrow_args(3)
  let held0 = p0.as_user_style_setting().as_jobject()
  args.set_obj(0, held0)
  let held1 = p1.as_user_style_setting_option().as_jobject()
  args.set_obj(1, held1)
  let held2 = p2.as_bi_function().as_jobject()
  args.set_obj(2, held2)
  let value = m_user_style__merge.invoke_obj(self.0, args)
  m_user_style__merge.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"<init>", b"(Landroidx/wear/watchface/style/UserStyle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#UserStyle(androidx.wear.watchface.style.UserStyle)>
pub fn[T : IsUserStyle] UserStyle::new(user_style : T) -> UserStyle {
  let made = m_user_style__new.invoke_new_obj(
    user_style.as_user_style().as_jobject(),
  )
  match made {
    Some(obj) => UserStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style__new_array_byte_user_style_schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"<init>", b"([BLandroidx/wear/watchface/style/UserStyleSchema;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#UserStyle(byte[],%20androidx.wear.watchface.style.UserStyleSchema)>
pub fn[T : IsUserStyleSchema] UserStyle::new_array_byte_user_style_schema(
  byte_array : @JniRuntime.JByteArray,
  style_schema : T,
) -> UserStyle {
  let args = m_user_style__new_array_byte_user_style_schema.borrow_args(2)
  let held0 = byte_array.as_jobject()
  args.set_obj(0, held0)
  let held1 = style_schema.as_user_style_schema().as_jobject()
  args.set_obj(1, held1)
  let made = m_user_style__new_array_byte_user_style_schema.invoke_new(args)
  m_user_style__new_array_byte_user_style_schema.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UserStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style__new_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"<init>", b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<Landroidx/wear/watchface/style/UserStyleSetting;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#UserStyle(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] UserStyle::new_map(
  selected_options : T,
) -> UserStyle {
  let made = m_user_style__new_map.invoke_new_obj(
    selected_options.as_map().as_jobject(),
  )
  match made {
    Some(obj) => UserStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style__new_user_style_data_user_style_schema : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"<init>", b"(Landroidx/wear/watchface/style/UserStyleData;Landroidx/wear/watchface/style/UserStyleSchema;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#UserStyle(androidx.wear.watchface.style.UserStyleData,%20androidx.wear.watchface.style.UserStyleSchema)>
pub fn[T0 : IsUserStyleData, T1 : IsUserStyleSchema] UserStyle::new_user_style_data_user_style_schema(
  user_style : T0,
  style_schema : T1,
) -> UserStyle {
  let args = m_user_style__new_user_style_data_user_style_schema.borrow_args(2)
  let held0 = user_style.as_user_style_data().as_jobject()
  args.set_obj(0, held0)
  let held1 = style_schema.as_user_style_schema().as_jobject()
  args.set_obj(1, held1)
  let made = m_user_style__new_user_style_data_user_style_schema.invoke_new(
    args,
  )
  m_user_style__new_user_style_data_user_style_schema.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  match made {
    Some(obj) => UserStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style__put : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"put", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#put(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[T0 : IsUserStyleSetting, T1 : IsUserStyleSetting_Option] UserStyle::put(
  self : UserStyle,
  key : T0,
  value : T1,
) -> UserStyleSetting_Option? {
  let value = m_user_style__put.invoke_obj_obj_obj(
    self.0,
    key.as_user_style_setting().as_jobject(),
    value.as_user_style_setting_option().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__put_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"putAll", b"(Ljava/util/Map;)V", false,
)

///|
/// signature: (Ljava/util/Map<+Landroidx/wear/watchface/style/UserStyleSetting;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#putAll(java.util.Map)>
pub fn[T : @JavaUtil.IsMap] UserStyle::put_all(
  self : UserStyle,
  from : T,
) -> Unit {
  m_user_style__put_all.invoke_void_obj(self.0, from.as_map().as_jobject())
}

///|
let m_user_style__put_if_absent : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"putIfAbsent", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#putIfAbsent(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[T0 : IsUserStyleSetting, T1 : IsUserStyleSetting_Option] UserStyle::put_if_absent(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
) -> UserStyleSetting_Option? {
  let value = m_user_style__put_if_absent.invoke_obj_obj_obj(
    self.0,
    p0.as_user_style_setting().as_jobject(),
    p1.as_user_style_setting_option().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__remove : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"remove", b"(Ljava/lang/Object;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#remove(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyle::remove(
  self : UserStyle,
  key : T,
) -> UserStyleSetting_Option? {
  let value = m_user_style__remove.invoke_obj_obj(
    self.0,
    key.as_object().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__remove_object : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"remove", b"(Ljava/lang/Object;Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#remove(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : @JavaLang.IsObject] UserStyle::remove_object(
  self : UserStyle,
  key : T0,
  value : T1,
) -> Bool {
  let args = m_user_style__remove_object.borrow_args(2)
  let held0 = key.as_object().as_jobject()
  args.set_obj(0, held0)
  let held1 = value.as_object().as_jobject()
  args.set_obj(1, held1)
  let value = m_user_style__remove_object.invoke_bool(self.0, args)
  m_user_style__remove_object.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_user_style__replace : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"replace", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#replace(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[T0 : IsUserStyleSetting, T1 : IsUserStyleSetting_Option] UserStyle::replace(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
) -> UserStyleSetting_Option? {
  let value = m_user_style__replace.invoke_obj_obj_obj(
    self.0,
    p0.as_user_style_setting().as_jobject(),
    p1.as_user_style_setting_option().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_user_style__replace_all : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"replaceAll", b"(Ljava/util/function/BiFunction;)V",
  false,
)

///|
/// signature: (Ljava/util/function/BiFunction<-Landroidx/wear/watchface/style/UserStyleSetting;-Landroidx/wear/watchface/style/UserStyleSetting$Option;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#replaceAll(java.util.function.BiFunction)>
pub fn[T : @JavaUtilFunction.IsBiFunction] UserStyle::replace_all(
  self : UserStyle,
  p0 : T,
) -> Unit {
  m_user_style__replace_all.invoke_void_obj(
    self.0,
    p0.as_bi_function().as_jobject(),
  )
}

///|
let m_user_style__replace_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"replace", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;Landroidx/wear/watchface/style/UserStyleSetting$Option;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#replace(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option,%20androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[
  T0 : IsUserStyleSetting,
  T1 : IsUserStyleSetting_Option,
  T2 : IsUserStyleSetting_Option,
] UserStyle::replace_option(
  self : UserStyle,
  p0 : T0,
  p1 : T1,
  p2 : T2,
) -> Bool {
  let args = m_user_style__replace_option.borrow_args(3)
  let held0 = p0.as_user_style_setting().as_jobject()
  args.set_obj(0, held0)
  let held1 = p1.as_user_style_setting_option().as_jobject()
  args.set_obj(1, held1)
  let held2 = p2.as_user_style_setting_option().as_jobject()
  args.set_obj(2, held2)
  let value = m_user_style__replace_option.invoke_bool(self.0, args)
  m_user_style__replace_option.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  value
}

///|
let m_user_style__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"getSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#getSize()>
pub fn UserStyle::size(self : UserStyle) -> Int32 {
  let value = m_user_style__size.invoke_i32_0(self.0)
  value
}

///|
let m_user_style__to_mutable_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"toMutableUserStyle", b"()Landroidx/wear/watchface/style/MutableUserStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#toMutableUserStyle()>
pub fn UserStyle::to_mutable_user_style(self : UserStyle) -> MutableUserStyle {
  let value = m_user_style__to_mutable_user_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      MutableUserStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => MutableUserStyle::from_jobject(obj)
  }
}

///|
let m_user_style__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#toString()>
pub fn UserStyle::to_string_(self : UserStyle) -> String {
  let value = m_user_style__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style__to_user_style_data : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"toUserStyleData", b"()Landroidx/wear/watchface/style/UserStyleData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#toUserStyleData()>
pub fn UserStyle::to_user_style_data(self : UserStyle) -> UserStyleData {
  let value = m_user_style__to_user_style_data.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleData::from_jobject(obj)
  }
}

///|
let m_user_style__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/UserStyleWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#toWireFormat()>
pub fn UserStyle::to_wire_format(
  self : UserStyle,
) -> @AndroidxWearWatchfaceStyleData.UserStyleWireFormat {
  let value = m_user_style__to_wire_format.invoke_obj_0(self.0)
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
let m_user_style__values : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyle", b"getValues", b"()Ljava/util/Collection;",
  false,
)

///|
/// signature: ()Ljava/util/Collection<Landroidx/wear/watchface/style/UserStyleSetting$Option;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyle#getValues()>
pub fn UserStyle::values(
  self : UserStyle,
) -> @JavaUtil.Collection[UserStyleSetting_Option] {
  let value = m_user_style__values.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Collection::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Collection::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyle::cast(obj : T) -> UserStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Returns the value to which the specified key is mapped, or `defaultValue` if this map contains no mapping for the key.
/// signature: (Ljava/lang/Object;TV;)TV;
/// Docs: <https://developer.android.com/reference/java/util/Map#getOrDefault(java.lang.Object,%20java.lang.Object)>
pub fn[T0 : @JavaLang.IsObject, T1 : IsUserStyleSetting_Option] UserStyle::get_or_default(
  self : UserStyle,
  key : T0?,
  default_value : T1?,
) -> UserStyleSetting_Option? {
  let super_ : @JavaUtil.Map[UserStyleSetting, UserStyleSetting_Option] = @JavaUtil.Map::from_jobject(
    self.0,
  )
  super_.get_or_default(
    key,
    default_value.map(x => x.as_user_style_setting_option()),
  )
}

///|
/// Performs the given action for each entry in this map until all entries have been processed or the action throws an exception.
/// signature: (Ljava/util/function/BiConsumer<-TK;-TV;>;)V
/// Docs: <https://developer.android.com/reference/java/util/Map#forEach(java.util.function.BiConsumer)>
pub fn[T : @JavaUtilFunction.IsBiConsumer] UserStyle::for_each(
  self : UserStyle,
  action : T,
) -> Unit {
  let super_ : @JavaUtil.Map[UserStyleSetting, UserStyleSetting_Option] = @JavaUtil.Map::from_jobject(
    self.0,
  )
  super_.for_each(action)
}

///|
/// Iterate this `java.util.Map` as key/value pairs (`for k, v in map`),
/// through `entrySet()`.
pub fn UserStyle::iter2(
  self : UserStyle,
) -> Iter2[UserStyleSetting?, UserStyleSetting_Option?] {
  Iter2(
    @JniRuntime.java_map_iter2(self.0)
    .iter()
    .map(fn(p) {
      (
        p.0.map(UserStyleSetting::from_jobject),
        p.1.map(UserStyleSetting_Option::from_jobject),
      )
    }),
  )
}
