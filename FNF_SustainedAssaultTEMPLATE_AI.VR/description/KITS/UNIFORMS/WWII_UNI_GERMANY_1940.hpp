#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_LIB_GER_Schutze"
#define UNIFORM_LEADER "U_LIB_GER_Leutnant"

#define VEST "V_LIB_GER_VestKar98"
#define VEST_LEADER "V_LIB_GER_VestMP40"
#define VEST_AR "V_LIB_GER_VestMP40"
#define VEST_MEDIC "V_LIB_WP_Kar98Vest"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "fow_h_ger_m40_heer_01";
#define HELMET_CMDR "fow_h_ger_officer_cap"
#define HELMET_RECON "H_LIB_WP_Helmet"
#define HELMET_CREWMAN "H_LIB_WP_Helmet"
#define HELMET_PILOT "H_LIB_WP_Helmet"
#define HELMET_LEADER "fow_h_ger_officer_cap"
#define HELMET_TL "fow_h_ger_m38_feldmutze"
#define HELMET_MEDIC HELMET

#define BACKPACK "B_LIB_GER_Tonister34_cowhide"
#define BACKPACK_RADIO "TFAR_rt1523g_green"
#define BACKPACK_AR "B_LIB_GER_Backpack"
#define BACKPACK_AT "B_LIB_GER_SapperBackpack_empty"
#define BACKPACK_MEDIC "B_LIB_GER_MedicBackpack_Empty"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO
#define BACKPACK_CE "B_LIB_GER_SapperBackpack_empty"


class WWII_UNI_GERMANY_1940 {
  author = "Banks based off a kit by Mazz";
  description = "SUSASS WWII Early German Uniform";

  class BASE {
    uniform[] = {UNIFORM};
    vest[] = {VEST};
    headgear[] = {HELMET};
    backpack[] = {BACKPACK};
  };

  class RI : BASE {};

  class TL : BASE {
    headgear[] = {HELMET_TL};
    vest[] = {VEST_LEADER};
  };

  class SL : TL {
    uniform[] = {UNIFORM_LEADER};
    vest[] = {VEST_LEADER};
    headgear[] = {HELMET_LEADER};
  };
  class SGT : SL {
    uniform[] = {UNIFORM_LEADER};
    headgear[] = {HELMET_LEADER};
    vest[] = {VEST_LEADER};
  };
  class PL : BASE {
    uniform[] = {UNIFORM_LEADER};
    headgear[] = {HELMET_LEADER};
    vest[] = {VEST_LEADER};
  };

  class ARA : BASE {
    backpack[] = {BACKPACK_AR};
  };
  class AR : ARA {
    vest[] = {VEST_AR};
  };

  class GR : BASE {};

  class GRIR : BASE {};

  class MGA : BASE {
    backpack[] = {BACKPACK_AR};
  };

  class MG : MGA {
    backpack[] = {BACKPACK_AR};
  };

  class CE : BASE {
  backpack[] = {BACKPACK_CE};
  };

  class LAT : BASE {};

  class MATA1 : BASE {
    backpack[] = {BACKPACK_AT};
  };
  class MAT1 : MATA1 {};
  class MATA2 : BASE {
    backpack[] = {BACKPACK_AT};
  };
  class MAT2 : MATA2 {};

  class RIS : BASE {
    headgear[] = {HELMET_RECON};
  };

  class DM : BASE {};

  class SNP : BASE {
    headgear[] = {HELMET_RECON};
    uniform[] = {UNIFORM};
  };

  class CR : BASE {
    uniform[] = {UNIFORM};
    vest[] = {VEST_CREWMAN};
    headgear[] = {HELMET_CREWMAN};
  };

  class CRL : CR {
    backpack[] = {BACKPACK_RADIO};
  };

  class PI : BASE {
    vest[] = {VEST_PILOT};
    headgear[] = {HELMET_PILOT};
    backpack[] = {BACKPACK_RADIO};
  };

  class MED : BASE {
    headgear[] = {HELMET_MEDIC};
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
