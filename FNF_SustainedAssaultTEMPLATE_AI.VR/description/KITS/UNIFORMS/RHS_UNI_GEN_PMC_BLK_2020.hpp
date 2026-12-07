#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_ION_B_U_Uniform_01_URB", "UK3CB_ION_B_U_Uniform_05_URB", "UK3CB_NAP_B_U_Officer_Uniform_FLK_BLK"
#define UNIFORM_CREW "UK3CB_ION_B_U_H_Pilot_Uniform_01_URB"

#define VEST "V_PlateCarrier1_blk", "UK3CB_ION_B_V_PlateCarrier1_blk_01", "UK3CB_AAF_O_V_Eagle_CREW_DIGI_BLK", "UK3CB_TKA_B_V_GA_LITE_BLK", "UK3CB_V_MBAV_LIGHT_BLK"
#define VEST_LEADER VEST
#define VEST_AR "UK3CB_APD_B_V_TacVest_BLK_01"
#define VEST_MEDIC "UK3CB_APD_B_V_TacVest_BLK_01"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST
#define VEST_GREN "UK3CB_V_MBAV_GRENADIER_BLK"

#define HELMET "UK3CB_ANP_B_H_6b27m_BLK", "UK3CB_H_Turban_Neckwrap_02_Blk", "H_Bandanna_gry", "UK3CB_H_Beanie_02_BLK", "UK3CB_H_Cap_Back_Earpiece_ION_BLK", "rhssaf_helmet_m97_black_nocamo_black_ess", "rhsusf_opscore_bk_pelt", "rhsusf_opscore_bk"
#define HELMET_CMDR "H_Beret_blk"
#define HELMET_RECON "UK3CB_LSM_B_H_BoonieHat_BLK"
#define HELMET_CREWMAN "H_HelmetCrew_I"
#define HELMET_PILOT "rhsusf_hgu56p_white"

#define BACKPACK "UK3CB_ION_B_B_ASS_BLK_01"
#define BACKPACK_RADIO "UK3CB_B_B_Backpack_Radio_Chem"
#define BACKPACK_AR "UK3CB_ION_B_B_ENG_BLK"
#define BACKPACK_AT "UK3CB_ION_B_B_ENG_BLK"
#define BACKPACK_MEDIC "UK3CB_ION_B_B_ENG_BLK"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_PMC_BLK_2020 {
  author = "Banks";
  description = "PMC: Modern Private Military Company Black Camouflage";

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
	headgear[] = {HELMET_CMDR};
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

  class GR : BASE {
  vest[] = {VEST_GREN};

  };

  class GRIR : GR {};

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
    uniform[] = {UNIFORM};
  };

  class CR : BASE {
    uniform[] = {UNIFORM_CREW};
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
    uniform[] = {UNIFORM_CREW};
  };

  class MED : BASE {
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
