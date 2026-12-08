///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText>
/// java: androidx.wear.watchface.complications.data.ComplicationText
pub struct ComplicationText(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for ComplicationText with fn as_jobject(self) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for ComplicationText with fn from_jobject(obj) {
  ComplicationText(obj)
}

///|
pub impl @JniRuntime.JavaObject for ComplicationText with fn static_class_name() {
  Some(b"androidx/wear/watchface/complications/data/ComplicationText")
}

///|
pub impl Eq for ComplicationText with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for ComplicationText with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for ComplicationText with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend ComplicationText with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend ComplicationText with Eq::{equal, not_equal}

///|
pub extend ComplicationText with Hash::{hash_combine, hash}

///|
pub extend ComplicationText with Show::{output, to_string}

///|
pub impl @debug.Debug for ComplicationText with fn to_repr(self) {
  @debug.Repr::opaque_(
    "ComplicationText",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend ComplicationText with @debug.Debug::{to_repr}

///|
pub(open) trait IsComplicationText {
  fn as_complication_text(Self) -> ComplicationText
}

///|
pub impl IsComplicationText for ComplicationText with fn as_complication_text(
  self,
) {
  self
}

///|
pub extend ComplicationText with IsComplicationText::{as_complication_text}

///|
pub impl @JavaLang.IsObject for ComplicationText with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend ComplicationText with @JavaLang.IsObject::{as_object}

///|
let f_complication_text__companion : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"Companion", b"Landroidx/wear/watchface/complications/data/ComplicationText$Companion;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#Companion>
pub fn ComplicationText::get_companion() -> ComplicationText_Companion {
  match f_complication_text__companion.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationText_Companion::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText_Companion::from_jobject(obj)
  }
}

///|
let f_complication_text__empty : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"EMPTY", b"Landroidx/wear/watchface/complications/data/ComplicationText;",
  true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#EMPTY>
pub fn ComplicationText::get_empty() -> ComplicationText {
  match f_complication_text__empty.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText::from_jobject(obj)
  }
}

///|
let f_complication_text__placeholder : @JniRuntime.FieldCell = @JniRuntime.FieldCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"PLACEHOLDER",
  b"Landroidx/wear/watchface/complications/data/ComplicationText;", true,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#PLACEHOLDER>
pub fn ComplicationText::get_placeholder() -> ComplicationText {
  match f_complication_text__placeholder.get_static_obj() {
    None => {
      @JniRuntime.abort_null()
      ComplicationText::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => ComplicationText::from_jobject(obj)
  }
}

///|
let m_complication_text__get_next_change_time : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"getNextChangeTime",
  b"(Ljava/time/Instant;)Ljava/time/Instant;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#getNextChangeTime(java.time.Instant)>
pub fn[T : @JavaTime.IsInstant] ComplicationText::get_next_change_time(
  self : ComplicationText,
  afterInstant : T,
) -> @JavaTime.Instant {
  let value = m_complication_text__get_next_change_time.invoke_obj_obj(
    self.0,
    afterInstant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaTime.Instant::from_jobject(obj)
  }
}

///|
let m_complication_text__get_text_at : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"getTextAt", b"(Landroid/content/res/Resources;Ljava/time/Instant;)Ljava/lang/CharSequence;",
  false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#getTextAt(android.content.res.Resources,%20java.time.Instant)>
pub fn[T0 : @AndroidContentRes.IsResources, T1 : @JavaTime.IsInstant] ComplicationText::get_text_at(
  self : ComplicationText,
  resources : T0,
  instant : T1,
) -> @JavaLang.CharSequence {
  let value = m_complication_text__get_text_at.invoke_obj_obj_obj(
    self.0,
    resources.as_resources().as_jobject(),
    instant.as_instant().as_jobject(),
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @JavaLang.CharSequence::from_jobject(@JniRuntime.null_object())
    }
    Some(obj) => @JavaLang.CharSequence::from_jobject(obj)
  }
}

///|
let m_complication_text__is_always_empty : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"isAlwaysEmpty",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#isAlwaysEmpty()>
pub fn ComplicationText::is_always_empty(self : ComplicationText) -> Bool {
  let value = m_complication_text__is_always_empty.invoke_bool_0(self.0)
  value
}

///|
let m_complication_text__is_placeholder : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"isPlaceholder",
  b"()Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#isPlaceholder()>
pub fn ComplicationText::is_placeholder(self : ComplicationText) -> Bool {
  let value = m_complication_text__is_placeholder.invoke_bool_0(self.0)
  value
}

///|
let m_complication_text__returns_same_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"returnsSameText",
  b"(Ljava/time/Instant;Ljava/time/Instant;)Z", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#returnsSameText(java.time.Instant,%20java.time.Instant)>
pub fn[T0 : @JavaTime.IsInstant, T1 : @JavaTime.IsInstant] ComplicationText::returns_same_text(
  self : ComplicationText,
  firstInstant : T0,
  secondInstant : T1,
) -> Bool {
  let args = m_complication_text__returns_same_text.borrow_args(2)
  let held0 = firstInstant.as_instant().as_jobject()
  args.set_obj(0, held0)
  let held1 = secondInstant.as_instant().as_jobject()
  args.set_obj(1, held1)
  let value = m_complication_text__returns_same_text.invoke_bool(self.0, args)
  m_complication_text__returns_same_text.release_args()
  @JniRuntime.keepalive(held0)
  @JniRuntime.keepalive(held1)
  value
}

///|
let m_complication_text__time_dependent_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"getTimeDependentText",
  b"()Landroid/support/wearable/complications/TimeDependentText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#getTimeDependentText()>
pub fn ComplicationText::time_dependent_text(
  self : ComplicationText,
) -> @AndroidSupportWearableComplications.TimeDependentText {
  let value = m_complication_text__time_dependent_text.invoke_obj_0(self.0)
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.TimeDependentText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.TimeDependentText::from_jobject(obj)
  }
}

///|
let m_complication_text__to_wire_complication_text : @JniRuntime.MemberCell = @JniRuntime.MemberCell::make(
  b"androidx/wear/watchface/complications/data/ComplicationText", b"toWireComplicationText",
  b"()Landroid/support/wearable/complications/ComplicationText;", false,
)

///|
/// Docs: <https://developer.android.com/reference/androidx/wear/watchface/complications/data/ComplicationText#toWireComplicationText()>
pub fn ComplicationText::to_wire_complication_text(
  self : ComplicationText,
) -> @AndroidSupportWearableComplications.ComplicationText {
  let value = m_complication_text__to_wire_complication_text.invoke_obj_0(
    self.0,
  )
  match value {
    None => {
      @JniRuntime.abort_null()
      @AndroidSupportWearableComplications.ComplicationText::from_jobject(
        @JniRuntime.null_object(),
      )
    }
    Some(obj) =>
      @AndroidSupportWearableComplications.ComplicationText::from_jobject(obj)
  }
}

///|
pub fn[T : @JniRuntime.JavaObject] ComplicationText::cast(
  obj : T,
) -> ComplicationText? {
  @JniRuntime.cast(obj.as_jobject())
}

///|
/// Proxy implementing `androidx.wear.watchface.complications.data.ComplicationText`.
pub fn ComplicationText::implement(
  get_text_at~ : (@AndroidContentRes.Resources, @JavaTime.Instant) -> @JavaLang.CharSequence raise?,
  returns_same_text? : (@JavaTime.Instant, @JavaTime.Instant) -> Bool raise?,
  get_next_change_time~ : (@JavaTime.Instant) -> @JavaTime.Instant raise?,
  is_always_empty? : () -> Bool raise?,
  time_dependent_text~ : () -> @AndroidSupportWearableComplications.TimeDependentText raise?,
  to_wire_complication_text~ : () -> @AndroidSupportWearableComplications.ComplicationText raise?,
) -> ComplicationText raise @JniRuntime.JniError {
  let __proxy = @JniRuntime.implement_sig(
    [b"androidx/wear/watchface/complications/data/ComplicationText"],
    (__sig, __args) => {
      if __sig ==
        "getTextAt(Landroid/content/res/Resources;Ljava/time/Instant;)Ljava/lang/CharSequence;" &&
        __args.length() >= 2 {
        let __a0 : @AndroidContentRes.Resources = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @AndroidContentRes.Resources::from_jobject(
              @JniRuntime.null_object(),
            )
          }
          Some(obj) => @AndroidContentRes.Resources::from_jobject(obj)
        }
        let __a1 : @JavaTime.Instant = match __args[1] {
          None => {
            @JniRuntime.abort_null()
            @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaTime.Instant::from_jobject(obj)
        }
        Some(get_text_at(__a0, __a1).as_jobject())
      } else if __sig ==
        "returnsSameText(Ljava/time/Instant;Ljava/time/Instant;)Z" &&
        __args.length() >= 2 {
        match returns_same_text {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => {
            let __a0 : @JavaTime.Instant = match __args[0] {
              None => {
                @JniRuntime.abort_null()
                @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaTime.Instant::from_jobject(obj)
            }
            let __a1 : @JavaTime.Instant = match __args[1] {
              None => {
                @JniRuntime.abort_null()
                @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
              }
              Some(obj) => @JavaTime.Instant::from_jobject(obj)
            }
            Some(@JniRuntime.box_bool(__cb(__a0, __a1)))
          }
        }
      } else if __sig ==
        "getNextChangeTime(Ljava/time/Instant;)Ljava/time/Instant;" &&
        __args.length() >= 1 {
        let __a0 : @JavaTime.Instant = match __args[0] {
          None => {
            @JniRuntime.abort_null()
            @JavaTime.Instant::from_jobject(@JniRuntime.null_object())
          }
          Some(obj) => @JavaTime.Instant::from_jobject(obj)
        }
        Some(get_next_change_time(__a0).as_jobject())
      } else if __sig == "isAlwaysEmpty()Z" {
        match is_always_empty {
          None => Some(@JniRuntime.box_bool(false))
          Some(__cb) => Some(@JniRuntime.box_bool(__cb()))
        }
      } else if __sig ==
        "getTimeDependentText()Landroid/support/wearable/complications/TimeDependentText;" {
        Some(time_dependent_text().as_jobject())
      } else if __sig ==
        "toWireComplicationText()Landroid/support/wearable/complications/ComplicationText;" {
        Some(to_wire_complication_text().as_jobject())
      } else {
        None
      }
    },
  )
  ComplicationText::from_jobject(__proxy)
}
