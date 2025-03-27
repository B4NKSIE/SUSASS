#include "..\undef.hpp" // Reset defines

#define UNIFORM "EAW_Chinese_Uniform_Shorts_Green"

#define VEST "EAW_Chinese_Bandolier_Rifle_Alt_Grenade"
#define VEST_LEADER "EAW_C96_Vest"
#define VEST_AR "EAW_ZB_Bandolier"
#define VEST_MEDIC "EAW_Chinese_Medic_Bag"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "EAW_SunHat"
#define HELMET_CMDR "EAW_Chinese_VisorCap_Tan"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "EAW_Chinese_Cap_Tan"
#define HELMET_PILOT "EAW_Chinese_Cap_Tan"

#define BACKPACK "EAW_Chinese_Backpack_German"
#define BACKPACK_RADIO "B_LIB_GER_Radio"
#define BACKPACK_AR "fow_b_ija_ammobox_wood"
#define BACKPACK_AT "EAW_Chinese_Backpack_German"
#define BACKPACK_MEDIC "fow_b_ija_ammobox_wood"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_CHINA {
  author = "Sam";
  description = "WW2: China";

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
