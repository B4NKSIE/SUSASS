#include "..\undef.hpp" // Reset defines

#define UNIFORM "fow_u_us_m41_04_private"
#define UNIFORM_LEADER "fow_u_us_m41_04_private"

#define VEST "fow_v_us_garand"
#define VEST_LEADER "fow_v_us_ab_carbine_nco_scr"
#define VEST_AR "fow_v_us_bar"
#define VEST_MEDIC "fow_v_us_medic"
#define VEST_CREWMAN "V_LIB_US_Vest_45"
#define VEST_PILOT "V_LIB_US_LifeVest"

#define HELMET "fow_h_us_m1", "fow_h_us_m1_closed", "fow_h_us_m1_folded", "fow_h_us_m1_net"
#define HELMET_CMDR "fow_h_us_m1_officer"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN HELMET
#define HELMET_PILOT "H_LIB_US_Helmet_Pilot"
#define HELMET_LEADER "fow_h_us_m1_officer"
#define HELMET_TL "fow_h_us_m1_officer"
#define HELMET_MEDIC "H_LIB_US_Helmet_Med"

#define BACKPACK "fow_b_us_m1928"
#define BACKPACK_RADIO "TFAR_rt1523g"
#define BACKPACK_AR "B_LIB_US_M36_Rocketbag_Empty"
#define BACKPACK_AT "B_LIB_US_M36_Rocketbag_Empty"
#define BACKPACK_MEDIC "fow_b_us_m1944"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO
#define BACKPACK_CE "fow_b_uk_bergenpack"


class WWII_UNI_USARMY_1940 {
  author = "Banks based off a kit by Mazz";
  description = "SUSASS WWII US Army Uniform";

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
