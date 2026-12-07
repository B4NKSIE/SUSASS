#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_LIB_WP_Soldier_camo_1", "U_LIB_WP_Soldier_camo_3"
#define UNIFORM_LEADER "U_LIB_WP_Soldier_camo_2"

#define VEST "V_LIB_WP_Kar98Vest"
#define VEST_LEADER "V_LIB_WP_OfficerVest"
#define VEST_AR "V_LIB_WP_MGVest"
#define VEST_MEDIC "V_LIB_WP_Kar98Vest"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "H_LIB_WP_Helmet"
#define HELMET_CMDR "H_LIB_WP_Helmet"
#define HELMET_RECON "H_LIB_WP_Helmet"
#define HELMET_CREWMAN "H_LIB_WP_Helmet"
#define HELMET_PILOT "H_LIB_WP_Helmet"
#define HELMET_LEADER "H_LIB_WP_Beret"
#define HELMET_TL "H_LIB_WP_Cap"
#define HELMET_MEDIC "H_LIB_WP_Helmet_med"

#define BACKPACK "B_LIB_GER_Backpack"
#define BACKPACK_RADIO "TFAR_rt1523g"
#define BACKPACK_AR "B_LIB_GER_Backpack"
#define BACKPACK_AT "B_LIB_GER_Backpack"
#define BACKPACK_MEDIC "fow_b_uk_bergenpack"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO
#define BACKPACK_CE "fow_b_uk_bergenpack"


class WWII_UNI_POLISH_1940 {
  author = "Banks based off a kit by Mazz";
  description = "SUSASS WWII Polish Uniform";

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

  class SL : BASE {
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
