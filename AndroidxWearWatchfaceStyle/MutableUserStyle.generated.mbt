///|
/// signature: Ljava/lang/Object;Ljava/lang/Iterable<Ljava/util/Map$Entry<+Landroidx/wear/watchface/style/UserStyleSetting;+Landroidx/wear/watchface/style/UserStyleSetting$Option;>;>;Lkotlin/jvm/internal/markers/KMappedMarker;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle>
/// java: androidx.wear.watchface.style.MutableUserStyle
pub struct MutableUserStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for MutableUserStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for MutableUserStyle with fn from_jobject(obj) {
  MutableUserStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for MutableUserStyle with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/MutableUserStyle")
}

///|
pub impl Eq for MutableUserStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for MutableUserStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for MutableUserStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend MutableUserStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend MutableUserStyle with Eq::{equal, not_equal}

///|
pub extend MutableUserStyle with Hash::{hash_combine, hash}

///|
pub extend MutableUserStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for MutableUserStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "MutableUserStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend MutableUserStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsMutableUserStyle {
  fn as_mutable_user_style(Self) -> MutableUserStyle
}

///|
pub impl IsMutableUserStyle for MutableUserStyle with fn as_mutable_user_style(
  self,
) {
  self
}

///|
pub extend MutableUserStyle with IsMutableUserStyle::{as_mutable_user_style}

///|
pub impl @JavaLang.IsIterable for MutableUserStyle with fn as_iterable(self) {
  @JavaLang.Iterable::from_jobject(self.0)
}

///|
pub extend MutableUserStyle with @JavaLang.IsIterable::{as_iterable}

///|
pub impl @JavaLang.IsObject for MutableUserStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend MutableUserStyle with @JavaLang.IsObject::{as_object}

///|
pub impl @KotlinJvmInternalMarkers.IsKMappedMarker for MutableUserStyle with fn as_k_mapped_marker(
  self,
) {
  @KotlinJvmInternalMarkers.KMappedMarker::from_jobject(self.0)
}

///|
pub extend MutableUserStyle with @KotlinJvmInternalMarkers.IsKMappedMarker::{
  as_k_mapped_marker,
}

///|
let m_mutable_user_style__get : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"get", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#get(androidx.wear.watchface.style.UserStyleSetting.Id)>
pub fn[T : IsUserStyleSetting_Id] MutableUserStyle::get(
  self : MutableUserStyle,
  setting_id : T,
) -> UserStyleSetting_Option? {
  let value = m_mutable_user_style__get.invoke_obj_obj(
    self.0,
    setting_id.as_user_style_setting_id().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_mutable_user_style__get_user_style_setting : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"get", b"(Landroidx/wear/watchface/style/UserStyleSetting;)Landroidx/wear/watchface/style/UserStyleSetting$Option;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#get(androidx.wear.watchface.style.UserStyleSetting)>
pub fn[T : IsUserStyleSetting] MutableUserStyle::get_user_style_setting(
  self : MutableUserStyle,
  setting : T,
) -> UserStyleSetting_Option? {
  let value = m_mutable_user_style__get_user_style_setting.invoke_obj_obj(
    self.0,
    setting.as_user_style_setting().as_jobject(),
  )
  match value {
    None => None
    Some(obj) => Some(UserStyleSetting_Option::from_jobject(obj))
  }
}

///|
let m_mutable_user_style__iterator : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"iterator", b"()Ljava/util/Iterator;",
  false,
)

///|
/// signature: ()Ljava/util/Iterator<Ljava/util/Map$Entry<Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;>;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#iterator()>
pub fn MutableUserStyle::iterator(
  self : MutableUserStyle,
) -> @JavaUtil.Iterator[
  @JavaUtil.Map_Entry[UserStyleSetting, UserStyleSetting_Option],
] {
  let value = m_mutable_user_style__iterator.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Iterator::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Iterator::from_jobject(obj)
  }
}

///|
let m_mutable_user_style__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"<init>", b"(Landroidx/wear/watchface/style/UserStyle;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#MutableUserStyle(androidx.wear.watchface.style.UserStyle)>
pub fn[T : IsUserStyle] MutableUserStyle::new(
  user_style : T,
) -> MutableUserStyle {
  let made = m_mutable_user_style__new.invoke_new_obj(
    user_style.as_user_style().as_jobject(),
  )
  match made {
    Some(obj) => MutableUserStyle::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      MutableUserStyle::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_mutable_user_style__set : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"set", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#set(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T0 : IsUserStyleSetting_Id, T1 : IsUserStyleSetting_Option_Id] MutableUserStyle::set(
  self : MutableUserStyle,
  setting_id : T0,
  option_id : T1,
) -> Unit {
  m_mutable_user_style__set.invoke_void_obj_obj(
    self.0,
    setting_id.as_user_style_setting_id().as_jobject(),
    option_id.as_user_style_setting_option_id().as_jobject(),
  )
}

///|
let m_mutable_user_style__set_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"set", b"(Landroidx/wear/watchface/style/UserStyleSetting$Id;Landroidx/wear/watchface/style/UserStyleSetting$Option;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#set(androidx.wear.watchface.style.UserStyleSetting.Id,%20androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[T0 : IsUserStyleSetting_Id, T1 : IsUserStyleSetting_Option] MutableUserStyle::set_option(
  self : MutableUserStyle,
  setting_id : T0,
  option : T1,
) -> Unit {
  m_mutable_user_style__set_option.invoke_void_obj_obj(
    self.0,
    setting_id.as_user_style_setting_id().as_jobject(),
    option.as_user_style_setting_option().as_jobject(),
  )
}

///|
let m_mutable_user_style__set_user_style_setting_id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"set", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option$Id;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#set(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option.Id)>
pub fn[T0 : IsUserStyleSetting, T1 : IsUserStyleSetting_Option_Id] MutableUserStyle::set_user_style_setting_id(
  self : MutableUserStyle,
  setting : T0,
  option_id : T1,
) -> Unit {
  m_mutable_user_style__set_user_style_setting_id.invoke_void_obj_obj(
    self.0,
    setting.as_user_style_setting().as_jobject(),
    option_id.as_user_style_setting_option_id().as_jobject(),
  )
}

///|
let m_mutable_user_style__set_user_style_setting_option : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"set", b"(Landroidx/wear/watchface/style/UserStyleSetting;Landroidx/wear/watchface/style/UserStyleSetting$Option;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#set(androidx.wear.watchface.style.UserStyleSetting,%20androidx.wear.watchface.style.UserStyleSetting.Option)>
pub fn[T0 : IsUserStyleSetting, T1 : IsUserStyleSetting_Option] MutableUserStyle::set_user_style_setting_option(
  self : MutableUserStyle,
  setting : T0,
  option : T1,
) -> Unit {
  m_mutable_user_style__set_user_style_setting_option.invoke_void_obj_obj(
    self.0,
    setting.as_user_style_setting().as_jobject(),
    option.as_user_style_setting_option().as_jobject(),
  )
}

///|
let m_mutable_user_style__size : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"getSize", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#getSize()>
pub fn MutableUserStyle::size(self : MutableUserStyle) -> Int32 {
  let value = m_mutable_user_style__size.invoke_i32_0(self.0)
  value
}

///|
let m_mutable_user_style__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#toString()>
pub fn MutableUserStyle::to_string_(self : MutableUserStyle) -> String {
  let value = m_mutable_user_style__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_mutable_user_style__to_user_style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/MutableUserStyle", b"toUserStyle", b"()Landroidx/wear/watchface/style/UserStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/MutableUserStyle#toUserStyle()>
pub fn MutableUserStyle::to_user_style(self : MutableUserStyle) -> UserStyle {
  let value = m_mutable_user_style__to_user_style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] MutableUserStyle::cast(
  obj : T,
) -> MutableUserStyle? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Performs the given action for each element of the `Iterable` until all elements have been processed or the action throws an exception.
/// signature: (Ljava/util/function/Consumer<-TT;>;)V
/// Docs: <https://developer.android.com/reference/java/lang/Iterable#forEach(java.util.function.Consumer)>
pub fn[T : @JavaUtilFunction.IsConsumer] MutableUserStyle::for_each(
  self : MutableUserStyle,
  action : T,
) -> Unit {
  let super_ : @JavaLang.Iterable[
    @JavaUtil.Map_Entry[UserStyleSetting, UserStyleSetting_Option],
  ] = @JavaLang.Iterable::from_jobject(self.0)
  super_.for_each(action)
}

///|
/// Iterate this `java.lang.Iterable` with MoonBit `Iter`.
/// Calls `iterator()` once, then one JNI call per `hasNext`/`next`. Elements are
/// `@JavaUtil.Map_Entry[UserStyleSetting, UserStyleSetting_Option]?` (`None` for Java `null`).
pub fn MutableUserStyle::iter(
  self : MutableUserStyle,
) -> Iter[@JavaUtil.Map_Entry[UserStyleSetting, UserStyleSetting_Option]?] {
  @JniRuntime.java_iterable_iter(self.0).map(fn(o) {
    match o {
      None => None
      Some(x) => Some(@JavaUtil.Map_Entry::from_jobject(x))
    }
  })
}
