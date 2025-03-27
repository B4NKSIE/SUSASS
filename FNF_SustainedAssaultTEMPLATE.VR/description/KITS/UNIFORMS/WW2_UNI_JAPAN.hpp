#include "..\undef.hpp" // Reset defines

#define UNIFORM "EAW_Type98_Corporal_Uniform"

#define VEST "EAW_Type90_RifleKit_Alt"
#define VEST_LEADER "EAW_Type90_RifleKit_Type95"
#define VEST_AR "EAW_Type11_Kit"
#define VEST_MEDIC "EAW_Type90_RifleKit_Medic"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "EAW_Type92_Back"
#define HELMET_CMDR "EAW_RJ_Japanese_Cap_Down"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "EAW_IJA_Cap_Wool"
#define HELMET_PILOT "EAW_IJA_Cap_Wool"

#define BACKPACK "EAW_Jyuban_GrenadierBag"
#define BACKPACK_RADIO "B_LIB_GER_Radio"
#define BACKPACK_AR "fow_b_ija_ammobox_wood"
#define BACKPACK_AT "EAW_Japanese_Backpack_Type5"
#define BACKPACK_MEDIC "fow_b_ija_ammobox_wood"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_JAPAN {
  author = "Sam";
  description = "WW2: Japan";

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
