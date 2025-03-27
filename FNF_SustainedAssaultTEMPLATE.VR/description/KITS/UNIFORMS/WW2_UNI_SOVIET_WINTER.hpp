#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_NORTH_SOV_Obr37_43_W_MKK_5"

#define VEST "V_NORTH_SOV_Belt_Late_Pistol_2"
#define VEST_LEADER "V_NORTH_SOV_Belt_Late_Pistol"
#define VEST_AR "V_NORTH_SOV_Belt_Late_SMG_3"
#define VEST_MEDIC VEST
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "H_NORTH_SOV_SSh39_Helmet_Winter_2"
#define HELMET_CMDR "H_NORTH_SOV_Obr40_Ushanka_fancy"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "H_NORTH_SOV_Tankerhelmet_beige_open"
#define HELMET_PILOT "H_NORTH_SOV_AIR_helmet_goggles"

#define BACKPACK "NORTH_SOV_Plash"
#define BACKPACK_RADIO "B_LIB_SOV_RA_Radio"
#define BACKPACK_AR "NORTH_SOV_Veshmeshok_Gasmaskbag_3"
#define BACKPACK_AT "NORTH_SOV_Veshmeshok_Gasmaskbag_3"
#define BACKPACK_MEDIC "B_LIB_GER_MedicBackpack_Empty"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_SOVIET_WINTER {
  author = "Sam";
  description = "WW2: Soviet Winter";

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
