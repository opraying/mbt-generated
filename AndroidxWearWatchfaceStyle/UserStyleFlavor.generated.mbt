///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor>
/// java: androidx.wear.watchface.style.UserStyleFlavor
pub struct UserStyleFlavor(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavor with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavor with fn from_jobject(obj) {
  UserStyleFlavor(obj)
}

///|
pub impl @JniRuntime.JavaObject for UserStyleFlavor with fn static_class_name() {
  Some(b"androidx/wear/watchface/style/UserStyleFlavor")
}

///|
pub impl Eq for UserStyleFlavor with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for UserStyleFlavor with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for UserStyleFlavor with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend UserStyleFlavor with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend UserStyleFlavor with Eq::{equal, not_equal}

///|
pub extend UserStyleFlavor with Hash::{hash_combine, hash}

///|
pub extend UserStyleFlavor with Show::{output, to_string}

///|
pub impl @debug.Debug for UserStyleFlavor with fn to_repr(self) {
  @debug.Repr::opaque_(
    "UserStyleFlavor",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend UserStyleFlavor with @debug.Debug::{to_repr}

///|
pub(open) trait IsUserStyleFlavor {
  fn as_user_style_flavor(Self) -> UserStyleFlavor
}

///|
pub impl IsUserStyleFlavor for UserStyleFlavor with fn as_user_style_flavor(
  self,
) {
  self
}

///|
pub extend UserStyleFlavor with IsUserStyleFlavor::{as_user_style_flavor}

///|
pub impl @JavaLang.IsObject for UserStyleFlavor with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend UserStyleFlavor with @JavaLang.IsObject::{as_object}

///|
let f_user_style_flavor__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"Companion", b"Landroidx/wear/watchface/style/UserStyleFlavor$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#Companion>
pub fn UserStyleFlavor::get_companion() -> UserStyleFlavor_Companion {
  match f_user_style_flavor__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavor_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleFlavor_Companion::from_jobject(obj)
  }
}

///|
let m_user_style_flavor__complications : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"getComplications", b"()Ljava/util/Map;",
  false,
)

///|
/// signature: ()Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;>;
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#getComplications()>
pub fn UserStyleFlavor::complications(
  self : UserStyleFlavor,
) -> @JavaUtil.Map[
  @JavaLang.Integer,
  @AndroidxWearWatchfaceComplications.DefaultComplicationDataSourcePolicy,
] {
  let value = m_user_style_flavor__complications.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaUtil.Map::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaUtil.Map::from_jobject(obj)
  }
}

///|
let m_user_style_flavor__equals : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"equals", b"(Ljava/lang/Object;)Z",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#equals(java.lang.Object)>
pub fn[T : @JavaLang.IsObject] UserStyleFlavor::equals(
  self : UserStyleFlavor,
  other : T?,
) -> Bool {
  let held0 = match other {
    None => @JniRuntime.null_object()
    Some(obj) => obj.as_object().as_jobject()
  }
  let value = m_user_style_flavor__equals.invoke_bool_obj(self.0, held0)
  value
}

///|
let m_user_style_flavor__hash_code : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"hashCode", b"()I", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#hashCode()>
pub fn UserStyleFlavor::hash_code(self : UserStyleFlavor) -> Int32 {
  let value = m_user_style_flavor__hash_code.invoke_i32_0(self.0)
  value
}

///|
let m_user_style_flavor__id : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"getId", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#getId()>
pub fn UserStyleFlavor::id(self : UserStyleFlavor) -> String {
  let value = m_user_style_flavor__id.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_flavor__new : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"<init>", b"(Landroidx/wear/watchface/style/data/UserStyleFlavorWireFormat;)V",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#UserStyleFlavor(androidx.wear.watchface.style.data.UserStyleFlavorWireFormat)>
pub fn[T : @AndroidxWearWatchfaceStyleData.IsUserStyleFlavorWireFormat] UserStyleFlavor::new(
  wire_format : T,
) -> UserStyleFlavor {
  let made = m_user_style_flavor__new.invoke_new_obj(
    wire_format.as_user_style_flavor_wire_format().as_jobject(),
  )
  match made {
    Some(obj) => UserStyleFlavor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_flavor__new_string_user_style_data_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"<init>", b"(Ljava/lang/String;Landroidx/wear/watchface/style/UserStyleData;Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroidx/wear/watchface/style/UserStyleData;Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#UserStyleFlavor(java.lang.String,%20androidx.wear.watchface.style.UserStyleData,%20java.util.Map)>
pub fn[T1 : IsUserStyleData, T2 : @JavaUtil.IsMap] UserStyleFlavor::new_string_user_style_data_map(
  id : String,
  style : T1,
  complications : T2,
) -> UserStyleFlavor {
  let args = m_user_style_flavor__new_string_user_style_data_map.borrow_args(3)
  args.set_string(0, id)
  let held1 = style.as_user_style_data().as_jobject()
  args.set_obj(1, held1)
  let held2 = complications.as_map().as_jobject()
  args.set_obj(2, held2)
  let made = m_user_style_flavor__new_string_user_style_data_map.invoke_new(
    args,
  )
  args.drop_locals()
  m_user_style_flavor__new_string_user_style_data_map.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => UserStyleFlavor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_flavor__new_string_user_style_map : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"<init>", b"(Ljava/lang/String;Landroidx/wear/watchface/style/UserStyle;Ljava/util/Map;)V",
  false,
)

///|
/// signature: (Ljava/lang/String;Landroidx/wear/watchface/style/UserStyle;Ljava/util/Map<Ljava/lang/Integer;Landroidx/wear/watchface/complications/DefaultComplicationDataSourcePolicy;>;)V
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#UserStyleFlavor(java.lang.String,%20androidx.wear.watchface.style.UserStyle,%20java.util.Map)>
pub fn[T1 : IsUserStyle, T2 : @JavaUtil.IsMap] UserStyleFlavor::new_string_user_style_map(
  id : String,
  style : T1,
  complications : T2,
) -> UserStyleFlavor {
  let args = m_user_style_flavor__new_string_user_style_map.borrow_args(3)
  args.set_string(0, id)
  let held1 = style.as_user_style().as_jobject()
  args.set_obj(1, held1)
  let held2 = complications.as_map().as_jobject()
  args.set_obj(2, held2)
  let made = m_user_style_flavor__new_string_user_style_map.invoke_new(args)
  args.drop_locals()
  m_user_style_flavor__new_string_user_style_map.release_args()
  @JniRuntime.keepalive(held1)
  @JniRuntime.keepalive(held2)
  match made {
    Some(obj) => UserStyleFlavor::from_jobject(obj)
    None => {
      @JniRuntime.abort_null()
      UserStyleFlavor::from_jobject(@JniRuntime.null_object())
    }
  }
}

///|
let m_user_style_flavor__style : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"getStyle", b"()Landroidx/wear/watchface/style/UserStyleData;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#getStyle()>
pub fn UserStyleFlavor::style(self : UserStyleFlavor) -> UserStyleData {
  let value = m_user_style_flavor__style.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      UserStyleData::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => UserStyleData::from_jobject(obj)
  }
}

///|
let m_user_style_flavor__to_string_ : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"toString", b"()Ljava/lang/String;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#toString()>
pub fn UserStyleFlavor::to_string_(self : UserStyleFlavor) -> String {
  let value = m_user_style_flavor__to_string_.invoke_string_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      ""
    }
    Some(text) => text
  }
}

///|
let m_user_style_flavor__to_wire_format : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/style/UserStyleFlavor", b"toWireFormat", b"()Landroidx/wear/watchface/style/data/UserStyleFlavorWireFormat;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/style/UserStyleFlavor#toWireFormat()>
pub fn UserStyleFlavor::to_wire_format(
  self : UserStyleFlavor,
) -> @AndroidxWearWatchfaceStyleData.UserStyleFlavorWireFormat {
  let value = m_user_style_flavor__to_wire_format.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearWatchfaceStyleData.UserStyleFlavorWireFormat::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearWatchfaceStyleData.UserStyleFlavorWireFormat::from_jobject(
        obj,
      )
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] UserStyleFlavor::cast(
  obj : T,
) -> UserStyleFlavor? {
  @JniRuntime.cast(obj.as_jobject())
}
