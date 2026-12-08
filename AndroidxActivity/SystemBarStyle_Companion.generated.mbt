///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle.Companion>
/// java: androidx.activity.SystemBarStyle$Companion
pub struct SystemBarStyle_Companion(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SystemBarStyle_Companion with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SystemBarStyle_Companion with fn from_jobject(
  obj,
) {
  SystemBarStyle_Companion(obj)
}

///|
pub impl @JniRuntime.JavaObject for SystemBarStyle_Companion with fn static_class_name() {
  Some(b"androidx/activity/SystemBarStyle$Companion")
}

///|
pub impl Eq for SystemBarStyle_Companion with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SystemBarStyle_Companion with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SystemBarStyle_Companion with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SystemBarStyle_Companion with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SystemBarStyle_Companion with Eq::{equal, not_equal}

///|
pub extend SystemBarStyle_Companion with Hash::{hash_combine, hash}

///|
pub extend SystemBarStyle_Companion with Show::{output, to_string}

///|
pub impl @debug.Debug for SystemBarStyle_Companion with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SystemBarStyle_Companion",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SystemBarStyle_Companion with @debug.Debug::{to_repr}

///|
pub(open) trait IsSystemBarStyle_Companion {
  fn as_system_bar_style_companion(Self) -> SystemBarStyle_Companion
}

///|
pub impl IsSystemBarStyle_Companion for SystemBarStyle_Companion with fn as_system_bar_style_companion(
  self,
) {
  self
}

///|
pub extend SystemBarStyle_Companion with IsSystemBarStyle_Companion::{
  as_system_bar_style_companion,
}

///|
pub impl @JavaLang.IsObject for SystemBarStyle_Companion with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SystemBarStyle_Companion with @JavaLang.IsObject::{as_object}

///|
let m_system_bar_style_companion__auto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle$Companion", b"auto", b"(II)Landroidx/activity/SystemBarStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle.Companion#auto(int,%20int)>
pub fn SystemBarStyle_Companion::auto(
  self : SystemBarStyle_Companion,
  light_scrim : Int32,
  dark_scrim : Int32,
) -> SystemBarStyle {
  let value = m_system_bar_style_companion__auto.invoke_obj_i32_i32(
    self.0,
    light_scrim,
    dark_scrim,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
let m_system_bar_style_companion__auto_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle$Companion", b"auto", b"(IILkotlin/jvm/functions/Function1;)Landroidx/activity/SystemBarStyle;",
  false,
)

///|
/// signature: (IILkotlin/jvm/functions/Function1<-Landroid/content/res/Resources;Ljava/lang/Boolean;>;)Landroidx/activity/SystemBarStyle;
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle.Companion#auto(int,%20int,%20kotlin.jvm.functions.Function1)>
pub fn[T : @KotlinJvmFunctions.IsFunction1] SystemBarStyle_Companion::auto_function1(
  self : SystemBarStyle_Companion,
  light_scrim : Int32,
  dark_scrim : Int32,
  detect_dark_mode : T,
) -> SystemBarStyle {
  let args = m_system_bar_style_companion__auto_function1.borrow_args(3)
  args.set_i32(0, light_scrim)
  args.set_i32(1, dark_scrim)
  let held2 = detect_dark_mode.as_function1().as_jobject()
  args.set_obj(2, held2)
  let value = m_system_bar_style_companion__auto_function1.invoke_obj(
    self.0,
    args,
  )
  m_system_bar_style_companion__auto_function1.release_args()
  @JniRuntime.keepalive(held2)
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
let m_system_bar_style_companion__dark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle$Companion", b"dark", b"(I)Landroidx/activity/SystemBarStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle.Companion#dark(int)>
pub fn SystemBarStyle_Companion::dark(
  self : SystemBarStyle_Companion,
  scrim : Int32,
) -> SystemBarStyle {
  let value = m_system_bar_style_companion__dark.invoke_obj_i32(self.0, scrim)
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
let m_system_bar_style_companion__light : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle$Companion", b"light", b"(II)Landroidx/activity/SystemBarStyle;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle.Companion#light(int,%20int)>
pub fn SystemBarStyle_Companion::light(
  self : SystemBarStyle_Companion,
  scrim : Int32,
  dark_scrim : Int32,
) -> SystemBarStyle {
  let value = m_system_bar_style_companion__light.invoke_obj_i32_i32(
    self.0,
    scrim,
    dark_scrim,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SystemBarStyle_Companion::cast(
  obj : T,
) -> SystemBarStyle_Companion? {
  @JniRuntime.cast(obj.as_jobject())
}
