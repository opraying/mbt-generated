///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle>
/// java: androidx.activity.SystemBarStyle
pub struct SystemBarStyle(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for SystemBarStyle with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for SystemBarStyle with fn from_jobject(obj) {
  SystemBarStyle(obj)
}

///|
pub impl @JniRuntime.JavaObject for SystemBarStyle with fn static_class_name() {
  Some(b"androidx/activity/SystemBarStyle")
}

///|
pub impl Eq for SystemBarStyle with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for SystemBarStyle with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for SystemBarStyle with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend SystemBarStyle with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend SystemBarStyle with Eq::{equal, not_equal}

///|
pub extend SystemBarStyle with Hash::{hash_combine, hash}

///|
pub extend SystemBarStyle with Show::{output, to_string}

///|
pub impl @debug.Debug for SystemBarStyle with fn to_repr(self) {
  @debug.Repr::opaque_(
    "SystemBarStyle",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend SystemBarStyle with @debug.Debug::{to_repr}

///|
pub(open) trait IsSystemBarStyle {
  fn as_system_bar_style(Self) -> SystemBarStyle
}

///|
pub impl IsSystemBarStyle for SystemBarStyle with fn as_system_bar_style(self) {
  self
}

///|
pub extend SystemBarStyle with IsSystemBarStyle::{as_system_bar_style}

///|
pub impl @JavaLang.IsObject for SystemBarStyle with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend SystemBarStyle with @JavaLang.IsObject::{as_object}

///|
let f_system_bar_style__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/activity/SystemBarStyle", b"Companion", b"Landroidx/activity/SystemBarStyle$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle#Companion>
pub fn SystemBarStyle::get_companion() -> SystemBarStyle_Companion {
  match f_system_bar_style__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle_Companion::from_jobject(obj)
  }
}

///|
let m_system_bar_style__auto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle", b"auto", b"(II)Landroidx/activity/SystemBarStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle#auto(int,%20int)>
pub fn SystemBarStyle::auto(
  light_scrim : Int32,
  dark_scrim : Int32,
) -> SystemBarStyle {
  let args = m_system_bar_style__auto.borrow_args(2)
  args.set_i32(0, light_scrim)
  args.set_i32(1, dark_scrim)
  let value = m_system_bar_style__auto.invoke_static_obj(args)
  m_system_bar_style__auto.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
let m_system_bar_style__auto_function1 : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle", b"auto", b"(IILkotlin/jvm/functions/Function1;)Landroidx/activity/SystemBarStyle;",
  true,
)

///|
/// signature: (IILkotlin/jvm/functions/Function1<-Landroid/content/res/Resources;Ljava/lang/Boolean;>;)Landroidx/activity/SystemBarStyle;
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle#auto(int,%20int,%20kotlin.jvm.functions.Function1)>
pub fn[T : @KotlinJvmFunctions.IsFunction1] SystemBarStyle::auto_function1(
  light_scrim : Int32,
  dark_scrim : Int32,
  detect_dark_mode : T,
) -> SystemBarStyle {
  let args = m_system_bar_style__auto_function1.borrow_args(3)
  args.set_i32(0, light_scrim)
  args.set_i32(1, dark_scrim)
  let held2 = detect_dark_mode.as_function1().as_jobject()
  args.set_obj(2, held2)
  let value = m_system_bar_style__auto_function1.invoke_static_obj(args)
  m_system_bar_style__auto_function1.release_args()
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
let m_system_bar_style__dark : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle", b"dark", b"(I)Landroidx/activity/SystemBarStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle#dark(int)>
pub fn SystemBarStyle::dark(scrim : Int32) -> SystemBarStyle {
  let value = m_system_bar_style__dark.invoke_static_obj_i32(scrim)
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
let m_system_bar_style__light : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/activity/SystemBarStyle", b"light", b"(II)Landroidx/activity/SystemBarStyle;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/activity/SystemBarStyle#light(int,%20int)>
pub fn SystemBarStyle::light(
  scrim : Int32,
  dark_scrim : Int32,
) -> SystemBarStyle {
  let args = m_system_bar_style__light.borrow_args(2)
  args.set_i32(0, scrim)
  args.set_i32(1, dark_scrim)
  let value = m_system_bar_style__light.invoke_static_obj(args)
  m_system_bar_style__light.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      SystemBarStyle::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => SystemBarStyle::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] SystemBarStyle::cast(
  obj : T,
) -> SystemBarStyle? {
  @JniRuntime.cast(obj.as_jobject())
}
