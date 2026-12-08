///|
/// Interface defining a single point of customization in a font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting>
/// java: androidx.wear.protolayout.LayoutElementBuilders$FontSetting
pub struct LayoutElementBuilders_FontSetting(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontSetting with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontSetting with fn from_jobject(
  obj,
) {
  LayoutElementBuilders_FontSetting(obj)
}

///|
pub impl @JniRuntime.JavaObject for LayoutElementBuilders_FontSetting with fn static_class_name() {
  Some(b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting")
}

///|
pub impl Eq for LayoutElementBuilders_FontSetting with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for LayoutElementBuilders_FontSetting with fn hash_combine(
  self,
  hasher,
) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for LayoutElementBuilders_FontSetting with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend LayoutElementBuilders_FontSetting with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend LayoutElementBuilders_FontSetting with Eq::{equal, not_equal}

///|
pub extend LayoutElementBuilders_FontSetting with Hash::{hash_combine, hash}

///|
pub extend LayoutElementBuilders_FontSetting with Show::{output, to_string}

///|
pub impl @debug.Debug for LayoutElementBuilders_FontSetting with fn to_repr(
  self,
) {
  @debug.Repr::opaque_(
    "LayoutElementBuilders_FontSetting",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend LayoutElementBuilders_FontSetting with @debug.Debug::{to_repr}

///|
pub(open) trait IsLayoutElementBuilders_FontSetting {
  fn as_layout_element_builders_font_setting(Self) -> LayoutElementBuilders_FontSetting
}

///|
pub impl IsLayoutElementBuilders_FontSetting for LayoutElementBuilders_FontSetting with fn as_layout_element_builders_font_setting(
  self,
) {
  self
}

///|
pub extend LayoutElementBuilders_FontSetting with IsLayoutElementBuilders_FontSetting::{
  as_layout_element_builders_font_setting,
}

///|
pub impl @JavaLang.IsObject for LayoutElementBuilders_FontSetting with fn as_object(
  self,
) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend LayoutElementBuilders_FontSetting with @JavaLang.IsObject::{
  as_object,
}

///|
let m_layout_element_builders_font_setting__fingerprint : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting", b"getFingerprint",
  b"()Landroidx/wear/protolayout/expression/Fingerprint;", false,
)

///|
/// Get the fingerprint for this object or null if unknown.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting#getFingerprint()>
pub fn LayoutElementBuilders_FontSetting::fingerprint(
  self : LayoutElementBuilders_FontSetting,
) -> @AndroidxWearProtolayoutExpression.Fingerprint? {
  let value = m_layout_element_builders_font_setting__fingerprint.invoke_obj_0(
    self.0,
  )
  match value {
    None => None
    Some(obj) =>
      Some(@AndroidxWearProtolayoutExpression.Fingerprint::from_jobject(obj))
  }
}

///|
let m_layout_element_builders_font_setting__tabular_num : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting", b"tabularNum",
  b"()Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;", true,
)

///|
/// `FontSetting` option for enabling displaying tabular numerals.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting#tabularNum()>
pub fn LayoutElementBuilders_FontSetting::tabular_num() -> LayoutElementBuilders_FontSetting {
  let value = m_layout_element_builders_font_setting__tabular_num.invoke_static_obj_0()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontSetting::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_FontSetting::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_setting__to_font_setting_proto : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting", b"toFontSettingProto",
  b"()Landroidx/wear/protolayout/proto/LayoutElementProto$FontSetting;", false,
)

///|
/// Get the protocol buffer representation of this object.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting#toFontSettingProto()>
pub fn LayoutElementBuilders_FontSetting::to_font_setting_proto(
  self : LayoutElementBuilders_FontSetting,
) -> @AndroidxWearProtolayoutProto.LayoutElementProto_FontSetting {
  let value = m_layout_element_builders_font_setting__to_font_setting_proto.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidxWearProtolayoutProto.LayoutElementProto_FontSetting::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidxWearProtolayoutProto.LayoutElementProto_FontSetting::from_jobject(
        obj,
      )
  }
}

///|
let m_layout_element_builders_font_setting__weight : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting", b"weight", b"(I)Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;",
  true,
)

///|
/// `FontSetting` option for custom weight for font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting#weight(int)>
pub fn LayoutElementBuilders_FontSetting::weight(
  value : Int32,
) -> LayoutElementBuilders_FontSetting {
  let value = m_layout_element_builders_font_setting__weight.invoke_static_obj_i32(
    value,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontSetting::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_FontSetting::from_jobject(obj)
  }
}

///|
let m_layout_element_builders_font_setting__width : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting", b"width", b"(F)Landroidx/wear/protolayout/LayoutElementBuilders$FontSetting;",
  true,
)

///|
/// `FontSetting` option for custom width for font.
/// Docs: <https://developer.android.com/reference/androidx/wear/protolayout/LayoutElementBuilders.FontSetting#width(float)>
pub fn LayoutElementBuilders_FontSetting::width(
  value : Float,
) -> LayoutElementBuilders_FontSetting {
  let args = m_layout_element_builders_font_setting__width.borrow_args(1)
  args.set_f32(0, value)
  let value = m_layout_element_builders_font_setting__width.invoke_static_obj(
    args,
  )
  m_layout_element_builders_font_setting__width.release_args()
  match value {
    None => {
      @JniRuntime.abort_null()
      LayoutElementBuilders_FontSetting::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => LayoutElementBuilders_FontSetting::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] LayoutElementBuilders_FontSetting::cast(
  obj : T,
) -> LayoutElementBuilders_FontSetting? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.protolayout.LayoutElementBuilders$FontSetting`.
pub fn LayoutElementBuilders_FontSetting::implement(
  to_font_setting_proto~ : () -> @AndroidxWearProtolayoutProto.LayoutElementProto_FontSetting raise?,
  fingerprint? : () -> @AndroidxWearProtolayoutExpression.Fingerprint? raise?,
) -> LayoutElementBuilders_FontSetting raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/protolayout/LayoutElementBuilders$FontSetting"],
    (__sig, _args) => {
      if __sig ==
        "toFontSettingProto()Landroidx/wear/protolayout/proto/LayoutElementProto$FontSetting;" {
        Some(to_font_setting_proto().as_jobject())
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
  LayoutElementBuilders_FontSetting::from_jobject(__proxy)
}
