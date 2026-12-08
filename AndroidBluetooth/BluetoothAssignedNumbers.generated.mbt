///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers>
/// java: android.bluetooth.BluetoothAssignedNumbers
pub struct BluetoothAssignedNumbers(@JniRuntime.JObject)

///|
pub impl @JniRuntime.JavaObject for BluetoothAssignedNumbers with fn as_jobject(
  self,
) {
  self.0
}

///|
pub impl @JniRuntime.JavaObject for BluetoothAssignedNumbers with fn from_jobject(
  obj,
) {
  BluetoothAssignedNumbers(obj)
}

///|
pub impl @JniRuntime.JavaObject for BluetoothAssignedNumbers with fn static_class_name() {
  Some(b"android/bluetooth/BluetoothAssignedNumbers")
}

///|
pub impl Eq for BluetoothAssignedNumbers with fn equal(self, other) {
  self.0 == other.0
}

///|
pub impl Hash for BluetoothAssignedNumbers with fn hash_combine(self, hasher) {
  hasher.combine_int(self.0.hash())
}

///|
pub impl Show for BluetoothAssignedNumbers with fn output(self, logger) {
  logger.write_string(self.0.to_string())
}

///|
pub extend BluetoothAssignedNumbers with @JniRuntime.JavaObject::{
  as_jobject,
  from_jobject,
  static_class_name,
  tap,
}

///|
pub extend BluetoothAssignedNumbers with Eq::{equal, not_equal}

///|
pub extend BluetoothAssignedNumbers with Hash::{hash_combine, hash}

///|
pub extend BluetoothAssignedNumbers with Show::{output, to_string}

///|
pub impl @debug.Debug for BluetoothAssignedNumbers with fn to_repr(self) {
  @debug.Repr::opaque_(
    "BluetoothAssignedNumbers",
    @debug.Repr::literal(self.0.to_string()),
  )
}

///|
pub extend BluetoothAssignedNumbers with @debug.Debug::{to_repr}

///|
pub(open) trait IsBluetoothAssignedNumbers {
  fn as_bluetooth_assigned_numbers(Self) -> BluetoothAssignedNumbers
}

///|
pub impl IsBluetoothAssignedNumbers for BluetoothAssignedNumbers with fn as_bluetooth_assigned_numbers(
  self,
) {
  self
}

///|
pub extend BluetoothAssignedNumbers with IsBluetoothAssignedNumbers::{
  as_bluetooth_assigned_numbers,
}

///|
pub impl @JavaLang.IsObject for BluetoothAssignedNumbers with fn as_object(self) {
  @JavaLang.Object::from_jobject(self.0)
}

///|
pub extend BluetoothAssignedNumbers with @JavaLang.IsObject::{as_object}

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AAMP_OF_AMERICA>
pub const BluetoothAssignedNumbers_AAMP_OF_AMERICA : Int32 = 190

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ACCEL_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_ACCEL_SEMICONDUCTOR : Int32 = 74

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ACE_SENSOR>
pub const BluetoothAssignedNumbers_ACE_SENSOR : Int32 = 188

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ADIDAS>
pub const BluetoothAssignedNumbers_ADIDAS : Int32 = 195

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ADVANCED_PANMOBIL_SYSTEMS>
pub const BluetoothAssignedNumbers_ADVANCED_PANMOBIL_SYSTEMS : Int32 = 145

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AIROHA_TECHNOLOGY>
pub const BluetoothAssignedNumbers_AIROHA_TECHNOLOGY : Int32 = 148

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ALCATEL>
pub const BluetoothAssignedNumbers_ALCATEL : Int32 = 36

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ALPWISE>
pub const BluetoothAssignedNumbers_ALPWISE : Int32 = 154

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AMICCOM_ELECTRONICS>
pub const BluetoothAssignedNumbers_AMICCOM_ELECTRONICS : Int32 = 192

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#APLIX>
pub const BluetoothAssignedNumbers_APLIX : Int32 = 189

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#APPLE>
pub const BluetoothAssignedNumbers_APPLE : Int32 = 76

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#APT_LICENSING>
pub const BluetoothAssignedNumbers_APT_LICENSING : Int32 = 79

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ARCHOS>
pub const BluetoothAssignedNumbers_ARCHOS : Int32 = 207

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ARP_DEVICES>
pub const BluetoothAssignedNumbers_ARP_DEVICES : Int32 = 168

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ATHEROS_COMMUNICATIONS>
pub const BluetoothAssignedNumbers_ATHEROS_COMMUNICATIONS : Int32 = 69

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ATMEL>
pub const BluetoothAssignedNumbers_ATMEL : Int32 = 19

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AUSTCO_COMMUNICATION_SYSTEMS>
pub const BluetoothAssignedNumbers_AUSTCO_COMMUNICATION_SYSTEMS : Int32 = 213

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AUTONET_MOBILE>
pub const BluetoothAssignedNumbers_AUTONET_MOBILE : Int32 = 127

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AVAGO>
pub const BluetoothAssignedNumbers_AVAGO : Int32 = 78

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#AVM_BERLIN>
pub const BluetoothAssignedNumbers_AVM_BERLIN : Int32 = 31

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#A_AND_D_ENGINEERING>
pub const BluetoothAssignedNumbers_A_AND_D_ENGINEERING : Int32 = 105

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#A_AND_R_CAMBRIDGE>
pub const BluetoothAssignedNumbers_A_AND_R_CAMBRIDGE : Int32 = 124

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BANDSPEED>
pub const BluetoothAssignedNumbers_BANDSPEED : Int32 = 32

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BAND_XI_INTERNATIONAL>
pub const BluetoothAssignedNumbers_BAND_XI_INTERNATIONAL : Int32 = 100

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BDE_TECHNOLOGY>
pub const BluetoothAssignedNumbers_BDE_TECHNOLOGY : Int32 = 180

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BEATS_ELECTRONICS>
pub const BluetoothAssignedNumbers_BEATS_ELECTRONICS : Int32 = 204

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BEAUTIFUL_ENTERPRISE>
pub const BluetoothAssignedNumbers_BEAUTIFUL_ENTERPRISE : Int32 = 108

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BEKEY>
pub const BluetoothAssignedNumbers_BEKEY : Int32 = 178

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BELKIN_INTERNATIONAL>
pub const BluetoothAssignedNumbers_BELKIN_INTERNATIONAL : Int32 = 92

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BINAURIC>
pub const BluetoothAssignedNumbers_BINAURIC : Int32 = 203

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BIOSENTRONICS>
pub const BluetoothAssignedNumbers_BIOSENTRONICS : Int32 = 219

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BLUEGIGA>
pub const BluetoothAssignedNumbers_BLUEGIGA : Int32 = 71

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BLUERADIOS>
pub const BluetoothAssignedNumbers_BLUERADIOS : Int32 = 133

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BLUETOOTH_SIG>
pub const BluetoothAssignedNumbers_BLUETOOTH_SIG : Int32 = 63

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BLUETREK_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_BLUETREK_TECHNOLOGIES : Int32 = 151

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BOSE>
pub const BluetoothAssignedNumbers_BOSE : Int32 = 158

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BRIARTEK>
pub const BluetoothAssignedNumbers_BRIARTEK : Int32 = 109

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#BROADCOM>
pub const BluetoothAssignedNumbers_BROADCOM : Int32 = 15

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CAEN_RFID>
pub const BluetoothAssignedNumbers_CAEN_RFID : Int32 = 170

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CAMBRIDGE_SILICON_RADIO>
pub const BluetoothAssignedNumbers_CAMBRIDGE_SILICON_RADIO : Int32 = 10

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CATC>
pub const BluetoothAssignedNumbers_CATC : Int32 = 52

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CINETIX>
pub const BluetoothAssignedNumbers_CINETIX : Int32 = 175

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CLARINOX_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_CLARINOX_TECHNOLOGIES : Int32 = 179

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#COLORFY>
pub const BluetoothAssignedNumbers_COLORFY : Int32 = 156

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#COMMIL>
pub const BluetoothAssignedNumbers_COMMIL : Int32 = 51

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CONEXANT_SYSTEMS>
pub const BluetoothAssignedNumbers_CONEXANT_SYSTEMS : Int32 = 28

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CONNECTBLUE>
pub const BluetoothAssignedNumbers_CONNECTBLUE : Int32 = 113

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CONTINENTAL_AUTOMOTIVE>
pub const BluetoothAssignedNumbers_CONTINENTAL_AUTOMOTIVE : Int32 = 75

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CONWISE_TECHNOLOGY>
pub const BluetoothAssignedNumbers_CONWISE_TECHNOLOGY : Int32 = 66

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#CREATIVE_TECHNOLOGY>
pub const BluetoothAssignedNumbers_CREATIVE_TECHNOLOGY : Int32 = 118

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#C_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_C_TECHNOLOGIES : Int32 = 38

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#DANLERS>
pub const BluetoothAssignedNumbers_DANLERS : Int32 = 225

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#DELORME_PUBLISHING_COMPANY>
pub const BluetoothAssignedNumbers_DELORME_PUBLISHING_COMPANY : Int32 = 128

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#DEXCOM>
pub const BluetoothAssignedNumbers_DEXCOM : Int32 = 208

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#DIALOG_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_DIALOG_SEMICONDUCTOR : Int32 = 210

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#DIGIANSWER>
pub const BluetoothAssignedNumbers_DIGIANSWER : Int32 = 12

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ECLIPSE>
pub const BluetoothAssignedNumbers_ECLIPSE : Int32 = 53

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ECOTEST>
pub const BluetoothAssignedNumbers_ECOTEST : Int32 = 136

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ELGATO_SYSTEMS>
pub const BluetoothAssignedNumbers_ELGATO_SYSTEMS : Int32 = 206

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#EM_MICROELECTRONIC_MARIN>
pub const BluetoothAssignedNumbers_EM_MICROELECTRONIC_MARIN : Int32 = 90

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#EQUINOX_AG>
pub const BluetoothAssignedNumbers_EQUINOX_AG : Int32 = 134

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ERICSSON_TECHNOLOGY>
pub const BluetoothAssignedNumbers_ERICSSON_TECHNOLOGY : Int32 = 0

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#EVLUMA>
pub const BluetoothAssignedNumbers_EVLUMA : Int32 = 201

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#FREE2MOVE>
pub const BluetoothAssignedNumbers_FREE2MOVE : Int32 = 83

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#FUNAI_ELECTRIC>
pub const BluetoothAssignedNumbers_FUNAI_ELECTRIC : Int32 = 144

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GARMIN_INTERNATIONAL>
pub const BluetoothAssignedNumbers_GARMIN_INTERNATIONAL : Int32 = 135

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GCT_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_GCT_SEMICONDUCTOR : Int32 = 45

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GELO>
pub const BluetoothAssignedNumbers_GELO : Int32 = 200

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GENEQ>
pub const BluetoothAssignedNumbers_GENEQ : Int32 = 194

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GENERAL_MOTORS>
pub const BluetoothAssignedNumbers_GENERAL_MOTORS : Int32 = 104

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GENNUM>
pub const BluetoothAssignedNumbers_GENNUM : Int32 = 59

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GEOFORCE>
pub const BluetoothAssignedNumbers_GEOFORCE : Int32 = 157

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GIBSON_GUITARS>
pub const BluetoothAssignedNumbers_GIBSON_GUITARS : Int32 = 98

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GN_NETCOM>
pub const BluetoothAssignedNumbers_GN_NETCOM : Int32 = 103

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GN_RESOUND>
pub const BluetoothAssignedNumbers_GN_RESOUND : Int32 = 137

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GOOGLE>
pub const BluetoothAssignedNumbers_GOOGLE : Int32 = 224

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GREEN_THROTTLE_GAMES>
pub const BluetoothAssignedNumbers_GREEN_THROTTLE_GAMES : Int32 = 172

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#GROUP_SENSE>
pub const BluetoothAssignedNumbers_GROUP_SENSE : Int32 = 115

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#HANLYNN_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_HANLYNN_TECHNOLOGIES : Int32 = 123

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#HARMAN_INTERNATIONAL>
pub const BluetoothAssignedNumbers_HARMAN_INTERNATIONAL : Int32 = 87

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#HEWLETT_PACKARD>
pub const BluetoothAssignedNumbers_HEWLETT_PACKARD : Int32 = 101

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#HITACHI>
pub const BluetoothAssignedNumbers_HITACHI : Int32 = 41

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#HOSIDEN>
pub const BluetoothAssignedNumbers_HOSIDEN : Int32 = 221

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#IBM>
pub const BluetoothAssignedNumbers_IBM : Int32 = 3

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#INFINEON_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_INFINEON_TECHNOLOGIES : Int32 = 9

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#INGENIEUR_SYSTEMGRUPPE_ZAHN>
pub const BluetoothAssignedNumbers_INGENIEUR_SYSTEMGRUPPE_ZAHN : Int32 = 171

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#INTEGRATED_SILICON_SOLUTION>
pub const BluetoothAssignedNumbers_INTEGRATED_SILICON_SOLUTION : Int32 = 65

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#INTEGRATED_SYSTEM_SOLUTION>
pub const BluetoothAssignedNumbers_INTEGRATED_SYSTEM_SOLUTION : Int32 = 57

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#INTEL>
pub const BluetoothAssignedNumbers_INTEL : Int32 = 2

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#INVENTEL>
pub const BluetoothAssignedNumbers_INVENTEL : Int32 = 30

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#IPEXTREME>
pub const BluetoothAssignedNumbers_IPEXTREME : Int32 = 61

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#I_TECH_DYNAMIC_GLOBAL_DISTRIBUTION>
pub const BluetoothAssignedNumbers_I_TECH_DYNAMIC_GLOBAL_DISTRIBUTION : Int32 = 153

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#JAWBONE>
pub const BluetoothAssignedNumbers_JAWBONE : Int32 = 138

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#JIANGSU_TOPPOWER_AUTOMOTIVE_ELECTRONICS>
pub const BluetoothAssignedNumbers_JIANGSU_TOPPOWER_AUTOMOTIVE_ELECTRONICS : Int32 = 155

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#JOHNSON_CONTROLS>
pub const BluetoothAssignedNumbers_JOHNSON_CONTROLS : Int32 = 185

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#J_AND_M>
pub const BluetoothAssignedNumbers_J_AND_M : Int32 = 82

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#KAWANTECH>
pub const BluetoothAssignedNumbers_KAWANTECH : Int32 = 212

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#KC_TECHNOLOGY>
pub const BluetoothAssignedNumbers_KC_TECHNOLOGY : Int32 = 22

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#KENSINGTON_COMPUTER_PRODUCTS_GROUP>
pub const BluetoothAssignedNumbers_KENSINGTON_COMPUTER_PRODUCTS_GROUP : Int32 = 160

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#LAIRD_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_LAIRD_TECHNOLOGIES : Int32 = 119

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#LESSWIRE>
pub const BluetoothAssignedNumbers_LESSWIRE : Int32 = 121

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#LG_ELECTRONICS>
pub const BluetoothAssignedNumbers_LG_ELECTRONICS : Int32 = 196

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#LINAK>
pub const BluetoothAssignedNumbers_LINAK : Int32 = 164

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#LUCENT>
pub const BluetoothAssignedNumbers_LUCENT : Int32 = 7

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#LUDUS_HELSINKI>
pub const BluetoothAssignedNumbers_LUDUS_HELSINKI : Int32 = 132

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MACRONIX>
pub const BluetoothAssignedNumbers_MACRONIX : Int32 = 44

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MAGNETI_MARELLI>
pub const BluetoothAssignedNumbers_MAGNETI_MARELLI : Int32 = 169

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MANSELLA>
pub const BluetoothAssignedNumbers_MANSELLA : Int32 = 33

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MARVELL>
pub const BluetoothAssignedNumbers_MARVELL : Int32 = 72

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MATSUSHITA_ELECTRIC>
pub const BluetoothAssignedNumbers_MATSUSHITA_ELECTRIC : Int32 = 58

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MC10>
pub const BluetoothAssignedNumbers_MC10 : Int32 = 202

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MEDIATEK>
pub const BluetoothAssignedNumbers_MEDIATEK : Int32 = 70

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MESO_INTERNATIONAL>
pub const BluetoothAssignedNumbers_MESO_INTERNATIONAL : Int32 = 182

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#META_WATCH>
pub const BluetoothAssignedNumbers_META_WATCH : Int32 = 163

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MEWTEL_TECHNOLOGY>
pub const BluetoothAssignedNumbers_MEWTEL_TECHNOLOGY : Int32 = 47

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MICOMMAND>
pub const BluetoothAssignedNumbers_MICOMMAND : Int32 = 99

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MICROCHIP_TECHNOLOGY>
pub const BluetoothAssignedNumbers_MICROCHIP_TECHNOLOGY : Int32 = 205

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MICROSOFT>
pub const BluetoothAssignedNumbers_MICROSOFT : Int32 = 6

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MINDTREE>
pub const BluetoothAssignedNumbers_MINDTREE : Int32 = 106

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MISFIT_WEARABLES>
pub const BluetoothAssignedNumbers_MISFIT_WEARABLES : Int32 = 223

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MITEL_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_MITEL_SEMICONDUCTOR : Int32 = 16

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MITSUBISHI_ELECTRIC>
pub const BluetoothAssignedNumbers_MITSUBISHI_ELECTRIC : Int32 = 20

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MOBILIAN_CORPORATION>
pub const BluetoothAssignedNumbers_MOBILIAN_CORPORATION : Int32 = 55

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MONSTER>
pub const BluetoothAssignedNumbers_MONSTER : Int32 = 112

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MOTOROLA>
pub const BluetoothAssignedNumbers_MOTOROLA : Int32 = 8

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MSTAR_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_MSTAR_SEMICONDUCTOR : Int32 = 122

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#MUZIK>
pub const BluetoothAssignedNumbers_MUZIK : Int32 = 222

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NEC>
pub const BluetoothAssignedNumbers_NEC : Int32 = 34

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NEC_LIGHTING>
pub const BluetoothAssignedNumbers_NEC_LIGHTING : Int32 = 149

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NEWLOGIC>
pub const BluetoothAssignedNumbers_NEWLOGIC : Int32 = 23

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NIKE>
pub const BluetoothAssignedNumbers_NIKE : Int32 = 120

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NINE_SOLUTIONS>
pub const BluetoothAssignedNumbers_NINE_SOLUTIONS : Int32 = 102

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NOKIA_MOBILE_PHONES>
pub const BluetoothAssignedNumbers_NOKIA_MOBILE_PHONES : Int32 = 1

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NORDIC_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_NORDIC_SEMICONDUCTOR : Int32 = 89

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#NORWOOD_SYSTEMS>
pub const BluetoothAssignedNumbers_NORWOOD_SYSTEMS : Int32 = 46

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ODM_TECHNOLOGY>
pub const BluetoothAssignedNumbers_ODM_TECHNOLOGY : Int32 = 150

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#OMEGAWAVE>
pub const BluetoothAssignedNumbers_OMEGAWAVE : Int32 = 174

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ONSET_COMPUTER>
pub const BluetoothAssignedNumbers_ONSET_COMPUTER : Int32 = 197

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#OPEN_INTERFACE>
pub const BluetoothAssignedNumbers_OPEN_INTERFACE : Int32 = 39

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#OTL_DYNAMICS>
pub const BluetoothAssignedNumbers_OTL_DYNAMICS : Int32 = 165

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PANDA_OCEAN>
pub const BluetoothAssignedNumbers_PANDA_OCEAN : Int32 = 166

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PARROT>
pub const BluetoothAssignedNumbers_PARROT : Int32 = 67

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PARTHUS_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_PARTHUS_TECHNOLOGIES : Int32 = 14

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PASSIF_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_PASSIF_SEMICONDUCTOR : Int32 = 176

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PETER_SYSTEMTECHNIK>
pub const BluetoothAssignedNumbers_PETER_SYSTEMTECHNIK : Int32 = 173

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PHILIPS_SEMICONDUCTORS>
pub const BluetoothAssignedNumbers_PHILIPS_SEMICONDUCTORS : Int32 = 37

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PLANTRONICS>
pub const BluetoothAssignedNumbers_PLANTRONICS : Int32 = 85

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#POLAR_ELECTRO>
pub const BluetoothAssignedNumbers_POLAR_ELECTRO : Int32 = 107

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#POLAR_ELECTRO_EUROPE>
pub const BluetoothAssignedNumbers_POLAR_ELECTRO_EUROPE : Int32 = 209

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#PROCTER_AND_GAMBLE>
pub const BluetoothAssignedNumbers_PROCTER_AND_GAMBLE : Int32 = 220

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUALCOMM>
pub const BluetoothAssignedNumbers_QUALCOMM : Int32 = 29

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUALCOMM_CONNECTED_EXPERIENCES>
pub const BluetoothAssignedNumbers_QUALCOMM_CONNECTED_EXPERIENCES : Int32 = 216

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUALCOMM_INNOVATION_CENTER>
pub const BluetoothAssignedNumbers_QUALCOMM_INNOVATION_CENTER : Int32 = 184

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUALCOMM_LABS>
pub const BluetoothAssignedNumbers_QUALCOMM_LABS : Int32 = 140

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUALCOMM_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_QUALCOMM_TECHNOLOGIES : Int32 = 215

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUINTIC>
pub const BluetoothAssignedNumbers_QUINTIC : Int32 = 142

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#QUUPPA>
pub const BluetoothAssignedNumbers_QUUPPA : Int32 = 199

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RALINK_TECHNOLOGY>
pub const BluetoothAssignedNumbers_RALINK_TECHNOLOGY : Int32 = 91

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RDA_MICROELECTRONICS>
pub const BluetoothAssignedNumbers_RDA_MICROELECTRONICS : Int32 = 97

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#REALTEK_SEMICONDUCTOR>
pub const BluetoothAssignedNumbers_REALTEK_SEMICONDUCTOR : Int32 = 93

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RED_M>
pub const BluetoothAssignedNumbers_RED_M : Int32 = 50

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RENESAS_TECHNOLOGY>
pub const BluetoothAssignedNumbers_RENESAS_TECHNOLOGY : Int32 = 54

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RESEARCH_IN_MOTION>
pub const BluetoothAssignedNumbers_RESEARCH_IN_MOTION : Int32 = 60

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RF_MICRO_DEVICES>
pub const BluetoothAssignedNumbers_RF_MICRO_DEVICES : Int32 = 40

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RIVIERAWAVES>
pub const BluetoothAssignedNumbers_RIVIERAWAVES : Int32 = 96

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ROHDE_AND_SCHWARZ>
pub const BluetoothAssignedNumbers_ROHDE_AND_SCHWARZ : Int32 = 25

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#RTX_TELECOM>
pub const BluetoothAssignedNumbers_RTX_TELECOM : Int32 = 21

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SAMSUNG_ELECTRONICS>
pub const BluetoothAssignedNumbers_SAMSUNG_ELECTRONICS : Int32 = 117

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SARIS_CYCLING_GROUP>
pub const BluetoothAssignedNumbers_SARIS_CYCLING_GROUP : Int32 = 177

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SEERS_TECHNOLOGY>
pub const BluetoothAssignedNumbers_SEERS_TECHNOLOGY : Int32 = 125

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SEIKO_EPSON>
pub const BluetoothAssignedNumbers_SEIKO_EPSON : Int32 = 64

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SELFLY>
pub const BluetoothAssignedNumbers_SELFLY : Int32 = 198

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SEMILINK>
pub const BluetoothAssignedNumbers_SEMILINK : Int32 = 226

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SENNHEISER_COMMUNICATIONS>
pub const BluetoothAssignedNumbers_SENNHEISER_COMMUNICATIONS : Int32 = 130

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SHANGHAI_SUPER_SMART_ELECTRONICS>
pub const BluetoothAssignedNumbers_SHANGHAI_SUPER_SMART_ELECTRONICS : Int32 = 114

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SHENZHEN_EXCELSECU_DATA_TECHNOLOGY>
pub const BluetoothAssignedNumbers_SHENZHEN_EXCELSECU_DATA_TECHNOLOGY : Int32 = 193

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SIGNIA_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_SIGNIA_TECHNOLOGIES : Int32 = 27

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SILICON_WAVE>
pub const BluetoothAssignedNumbers_SILICON_WAVE : Int32 = 11

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SIRF_TECHNOLOGY>
pub const BluetoothAssignedNumbers_SIRF_TECHNOLOGY : Int32 = 80

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SOCKET_MOBILE>
pub const BluetoothAssignedNumbers_SOCKET_MOBILE : Int32 = 68

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SONY_ERICSSON>
pub const BluetoothAssignedNumbers_SONY_ERICSSON : Int32 = 86

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SOUND_ID>
pub const BluetoothAssignedNumbers_SOUND_ID : Int32 = 111

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SPORTS_TRACKING_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_SPORTS_TRACKING_TECHNOLOGIES : Int32 = 126

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SR_MEDIZINELEKTRONIK>
pub const BluetoothAssignedNumbers_SR_MEDIZINELEKTRONIK : Int32 = 161

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#STACCATO_COMMUNICATIONS>
pub const BluetoothAssignedNumbers_STACCATO_COMMUNICATIONS : Int32 = 77

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#STALMART_TECHNOLOGY>
pub const BluetoothAssignedNumbers_STALMART_TECHNOLOGY : Int32 = 191

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#STARKEY_LABORATORIES>
pub const BluetoothAssignedNumbers_STARKEY_LABORATORIES : Int32 = 186

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#STOLLMAN_E_PLUS_V>
pub const BluetoothAssignedNumbers_STOLLMAN_E_PLUS_V : Int32 = 143

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#STONESTREET_ONE>
pub const BluetoothAssignedNumbers_STONESTREET_ONE : Int32 = 94

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ST_MICROELECTRONICS>
pub const BluetoothAssignedNumbers_ST_MICROELECTRONICS : Int32 = 48

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SUMMIT_DATA_COMMUNICATIONS>
pub const BluetoothAssignedNumbers_SUMMIT_DATA_COMMUNICATIONS : Int32 = 110

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SUUNTO>
pub const BluetoothAssignedNumbers_SUUNTO : Int32 = 159

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SWIRL_NETWORKS>
pub const BluetoothAssignedNumbers_SWIRL_NETWORKS : Int32 = 181

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SYMBOL_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_SYMBOL_TECHNOLOGIES : Int32 = 42

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SYNOPSYS>
pub const BluetoothAssignedNumbers_SYNOPSYS : Int32 = 49

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#SYSTEMS_AND_CHIPS>
pub const BluetoothAssignedNumbers_SYSTEMS_AND_CHIPS : Int32 = 62

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#S_POWER_ELECTRONICS>
pub const BluetoothAssignedNumbers_S_POWER_ELECTRONICS : Int32 = 187

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TAIXINGBANG_TECHNOLOGY>
pub const BluetoothAssignedNumbers_TAIXINGBANG_TECHNOLOGY : Int32 = 211

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TENOVIS>
pub const BluetoothAssignedNumbers_TENOVIS : Int32 = 43

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TERAX>
pub const BluetoothAssignedNumbers_TERAX : Int32 = 56

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TEXAS_INSTRUMENTS>
pub const BluetoothAssignedNumbers_TEXAS_INSTRUMENTS : Int32 = 13

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#THINKOPTICS>
pub const BluetoothAssignedNumbers_THINKOPTICS : Int32 = 146

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#THREECOM>
pub const BluetoothAssignedNumbers_THREECOM : Int32 = 5

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#THREE_DIJOY>
pub const BluetoothAssignedNumbers_THREE_DIJOY : Int32 = 84

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#THREE_DSP>
pub const BluetoothAssignedNumbers_THREE_DSP : Int32 = 73

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TIMEKEEPING_SYSTEMS>
pub const BluetoothAssignedNumbers_TIMEKEEPING_SYSTEMS : Int32 = 131

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TIMEX_GROUP_USA>
pub const BluetoothAssignedNumbers_TIMEX_GROUP_USA : Int32 = 214

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TOPCORN_POSITIONING_SYSTEMS>
pub const BluetoothAssignedNumbers_TOPCORN_POSITIONING_SYSTEMS : Int32 = 139

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TOSHIBA>
pub const BluetoothAssignedNumbers_TOSHIBA : Int32 = 4

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TRANSILICA>
pub const BluetoothAssignedNumbers_TRANSILICA : Int32 = 24

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TRELAB>
pub const BluetoothAssignedNumbers_TRELAB : Int32 = 183

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TTPCOM>
pub const BluetoothAssignedNumbers_TTPCOM : Int32 = 26

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TXTR>
pub const BluetoothAssignedNumbers_TXTR : Int32 = 218

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#TZERO_TECHNOLOGIES>
pub const BluetoothAssignedNumbers_TZERO_TECHNOLOGIES : Int32 = 81

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#UNIVERSAL_ELECTRONICS>
pub const BluetoothAssignedNumbers_UNIVERSAL_ELECTRONICS : Int32 = 147

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#VERTU>
pub const BluetoothAssignedNumbers_VERTU : Int32 = 162

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#VISTEON>
pub const BluetoothAssignedNumbers_VISTEON : Int32 = 167

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#VIZIO>
pub const BluetoothAssignedNumbers_VIZIO : Int32 = 88

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#VOYETRA_TURTLE_BEACH>
pub const BluetoothAssignedNumbers_VOYETRA_TURTLE_BEACH : Int32 = 217

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#WAVEPLUS_TECHNOLOGY>
pub const BluetoothAssignedNumbers_WAVEPLUS_TECHNOLOGY : Int32 = 35

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#WICENTRIC>
pub const BluetoothAssignedNumbers_WICENTRIC : Int32 = 95

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#WIDCOMM>
pub const BluetoothAssignedNumbers_WIDCOMM : Int32 = 17

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#WUXI_VIMICRO>
pub const BluetoothAssignedNumbers_WUXI_VIMICRO : Int32 = 129

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ZEEVO>
pub const BluetoothAssignedNumbers_ZEEVO : Int32 = 18

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ZER01_TV>
pub const BluetoothAssignedNumbers_ZER01_TV : Int32 = 152

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ZOMM>
pub const BluetoothAssignedNumbers_ZOMM : Int32 = 116

///|
/// Docs: <https://developer.android.com/reference/android/bluetooth/BluetoothAssignedNumbers#ZSCAN_SOFTWARE>
pub const BluetoothAssignedNumbers_ZSCAN_SOFTWARE : Int32 = 141

///|
pub fn[T : @JniRuntime.JavaObject] BluetoothAssignedNumbers::cast(
  obj : T,
) -> BluetoothAssignedNumbers? {
  @JniRuntime.cast(obj.as_jobject())
}
