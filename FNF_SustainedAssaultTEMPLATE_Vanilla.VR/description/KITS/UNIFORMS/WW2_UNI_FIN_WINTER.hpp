#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_NORTH_FIN_M36_W_Greatcoat_camo_improv_6"

#define VEST "V_NORTH_FIN_Rifleman_1"
#define VEST_LEADER "V_NORTH_FIN_Officer_1"
#define VEST_AR "V_NORTH_FIN_LMG_2"
#define VEST_MEDIC "V_NORTH_FIN_Generic_4"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "H_NORTH_FIN_M40_Helmet_Winter_Camo"
#define HELMET_CMDR "H_NORTH_FIN_M39_furhat_fancy_general"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "H_NORTH_FIN_M39_summercap_ARM_headphones"
#define HELMET_PILOT "H_NORTH_FIN_M39_summercap_officer_AF_2"

#define BACKPACK "NORTH_fin_BreadBag"
#define BACKPACK_RADIO "NORTH_fin_Kyynel"
#define BACKPACK_AR "NORTH_fin_LS26Bag"
#define BACKPACK_AT "NORTH_fin_LS26Bag"
#define BACKPACK_MEDIC "NORTH_fin_MedicNCOBag"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_FIN_WINTER {
  author = "Sam";
  description = "WW2: Finland Winter";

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
