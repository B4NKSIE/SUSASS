#include "..\undef.hpp" // Reset defines

#define UNIFORM "fow_u_usmc_p42_01_camo01_1_private"

#define VEST "fow_v_usmc_bar"
#define VEST_LEADER "fow_v_usmc_bar"
#define VEST_AR "fow_v_usmc_bar"
#define VEST_MEDIC "fow_v_usmc_bar"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "fow_h_usmc_m1_camo_01"
#define HELMET_CMDR "fow_h_usmc_m1_camo_01"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "fow_h_usmc_m1_camo_01"
#define HELMET_PILOT "fow_h_us_flight_helmet"

#define BACKPACK "fow_b_usmc_m1928"
#define BACKPACK_RADIO "fow_b_us_radio"
#define BACKPACK_AR "B_LIB_US_Backpack_RocketBag_Empty"
#define BACKPACK_AT "B_LIB_US_Backpack_RocketBag_Empty"
#define BACKPACK_MEDIC "B_LIB_US_Backpack_RocketBag_Empty"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_US_USMC {
  author = "Sam";
  description = "WW2: US USMC";

  class BASE {
    uniform[] = {UNIFORM};
    vest[] = {VEST};
    headgear[] = {HELMET};
    backpack[] = {BACKPACK};
  };

  class RI : BASE {};

  class TL : BASE {
    vest[] = {VEST_LEADER};
    backpack[] = {BACKPACK_RADIO};
  };

  class SL : TL {};
  class SGT : SL {};
  class PL : SGT {};

  class ARA : BASE {
    backpack[] = {BACKPACK_AR};
  };
  class AR : ARA {
    vest[] = {VEST_AR};
  };

  class AB: BASE {};

  class GR : BASE {};

  class GRIR : BASE {};

  class MGA : BASE {
    backpack[] = {BACKPACK_AR};
  };

  class MG : MGA {
    backpack[] = {BACKPACK_AR};
  };

  class CE : BASE {};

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
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
