#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_ION_B_U_Uniform_01_WIN", "UK3CB_ION_B_U_Uniform_02_WIN"
#define UNIFORM_CREW "UK3CB_ION_B_U_H_Pilot_Uniform_01_WIN"

#define VEST "UK3CB_V_PlateCarrier1_win", "UK3CB_V_MBAV_GRENADIER_WIN", "UK3CB_V_Pilot_Vest_WIN"
#define VEST_LEADER VEST
#define VEST_AR "UK3CB_V_PlateCarrier1_win"
#define VEST_MEDIC "UK3CB_V_PlateCarrier1_win"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST
#define VEST_GREN "UK3CB_V_MBAV_GRENADIER_WIN"

#define HELMET "UK3CB_H_Bandanna_Win_Flora_Alt", "UK3CB_H_Bandanna_Win", "UK3CB_H_Beanie_02_Win_Float_Alt", "UK3CB_ION_B_H_OPSCORE_WIN", "UK3CB_H_Cap_Back_ION_WHI", "UK3CB_ION_B_H_OPSCORE_WIN"
#define HELMET_CMDR "UK3CB_H_Cap_Headset_ION_WHI"
#define HELMET_RECON "UK3CB_ADA_B_H_BoonieHat_CC"
#define HELMET_CREWMAN "H_HelmetCrew_I"
#define HELMET_PILOT "rhsusf_hgu56p_white"

#define BACKPACK "UK3CB_ION_B_B_ASS_WIN_01"
#define BACKPACK_RADIO "UK3CB_B_B_Backpack_Radio_Chem"
#define BACKPACK_AR "UK3CB_ION_B_B_ENG_WIN"
#define BACKPACK_AT "UK3CB_ION_B_B_ENG_WIN"
#define BACKPACK_MEDIC "UK3CB_ION_B_B_ENG_WIN"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_PMC_WNT_2020 {
  author = "Banks";
  description = "PMC: Modern Private Military Company Winter Camouflage";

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
