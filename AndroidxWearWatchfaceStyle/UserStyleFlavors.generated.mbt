///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors>
/// java: androidx.wear.watchface.style.UserStyleFlavors
pub struct UserStyleFlavors(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavors with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavors with fn from_jobject(obj) {
  UserStyleFlavors(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavors with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleFlavors")
}

///|
pub impl Eq for UserStyleFlavors with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleFlavors with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleFlavors with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleFlavors with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleFlavors with Eq::{equal, not_equal}

///|
pub extend UserStyleFlavors with Hash::{hash_combine, hash}

///|
pub extend UserStyleFlavors with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleFlavors with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleFlavors",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleFlavors with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleFlavors {
  fn as_user_style_flavors(Self) -> UserStyleFlavors
}

///|
pub impl IsUserStyleFlavors for UserStyleFlavors with fn as_user_style_flavors(
  self,
) {
  self
}

///|
pub extend UserStyleFlavors with IsUserStyleFlavors::{as_user_style_flavors}

///|
pub impl @JavaLang.IsObject for UserStyleFlavors with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleFlavors with @JavaLang.IsObject::{as_object}

///|
let f_user_style_flavors__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"Companion", b"Landroidx/wear/watchface/style/UserStyleFlavors$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#Companion>
pub fn UserStyleFlavors::get_companion() -> UserStyleFlavors_Companion {
  match f_user_style_flavors__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavors_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleFlavors_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_flavors__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleFlavors::equals(
  self : UserStyleFlavors,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_flavors__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style_flavors__flavors : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"getFlavors", b"()Ljava/util/List;",
  false,
)

///|
/// signature: ()Ljava/util/List<Landroidx/wear/watchface/style/UserStyleFlavor;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#getFlavors()>
pub fn UserStyleFlavors::flavors(
  self : UserStyleFlavors,
) -> @JavaUtil.List[UserStyleFlavor] {
  let value = m_user_style_flavors__flavors.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.List::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.List::from_jobject(obj)
  }
}

///|
let m_user_style_flavors__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#hashCode()>
pub fn UserStyleFlavors::hash_code(self : UserStyleFlavors) -> Int32 {
  let value = m_user_style_flavors__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_flavors__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"<init>", b"()V", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#UserStyleFlavors()>
pub fn UserStyleFlavors::new() -> UserStyleFlavors {
  let made = m_user_style_flavors__new.invoke_new_0()
  match made {
    Some(obj) => UserStyleFlavors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_flavors__new_list : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"<init>", b"(Ljava/util/List;)V",
  false,
)

///|
/// signature: (Ljava/util/List<Landroidx/wear/watchface/style/UserStyleFlavor;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#UserStyleFlavors(java.util.List)>
pub fn[T : @JavaUtil.IsList] UserStyleFlavors::new_list(
  flavors : T,
) -> UserStyleFlavors {
  let made = m_user_style_flavors__new_list.invoke_new_obj(
    flavors.as_list().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleFlavors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_flavors__new_user_style_flavors_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"<init>", b"(Landroidx/wear/watchface/style/data/UserStyleFlavorsWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#UserStyleFlavors(androidx.wear.watchface.style.data.UserStyleFlavorsWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsUserStyleFlavorsWireFormat] UserStyleFlavors::new_user_style_flavors_wire_format(
  wire_format : T,
) -> UserStyleFlavors {
  let made = m_user_style_flavors__new_user_style_flavors_wire_format.invoke_new_obj(
    wire_format.as_user_style_flavors_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleFlavors::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavors::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_flavors__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#toString()>
pub fn UserStyleFlavors::to_string_(self : UserStyleFlavors) -> String {
  let value = m_user_style_flavors__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_flavors__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavors", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/UserStyleFlavorsWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavors#toWireFormat()>
pub fn UserStyleFlavors::to_wire_format(
  self : UserStyleFlavors,
) -> @AndroidxWearWatchfaceStyleData.UserStyleFlavorsWireFormat {
  let value = m_user_style_flavors__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.UserStyleFlavorsWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.UserStyleFlavorsWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleFlavors::cast(
  obj : T,
) -> UserStyleFlavors? {
  @JniRuntime.cast(obj.as_jobject())
}
