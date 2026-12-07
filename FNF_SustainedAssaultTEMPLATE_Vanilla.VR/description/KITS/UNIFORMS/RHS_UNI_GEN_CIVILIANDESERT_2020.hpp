#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_ADC_C_U_01_C", "UK3CB_ADC_C_U_01_E", "UK3CB_ADC_C_U_01_G", "UK3CB_ADC_C_U_01_H", "UK3CB_ADC_C_U_01_J", "UK3CB_TKM_B_U_01_C", "UK3CB_ADC_C_U_01"

#define VEST "UK3CB_V_Pouch"
#define VEST_LEADER "UK3CB_V_Pouch"
#define VEST_AR VEST 
#define VEST_MEDIC VEST 
#define VEST_CREWMAN VEST 
#define VEST_PILOT VEST 

#define HELMET "UK3CB_H_Turban_Neckwrap_02_Yel", "UK3CB_H_Turban_Neckwrap_03_Yel", "UK3CB_ADE_O_H_Turban_01_2", "UK3CB_TKC_H_Turban_02_1", "UK3CB_TKC_H_Turban_03_1", "UK3CB_TKC_H_Turban_05_1", "UK3CB_TKC_H_Turban_04_1", "rhs_headband", ""
#define HELMET_CMDR "UK3CB_TKM_O_H_Turban_05_1"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "H_HelmetCrew_I"
#define HELMET_PILOT "rhsusf_hgu56p_mask_green", "rhsusf_hgu56p_visor_mask_green"

#define BACKPACK "UK3CB_B_Invisible"
#define BACKPACK_RADIO "UK3CB_CW_SOV_O_LATE_B_ASS_BERGEN_Radio"
#define BACKPACK_AR "rhs_tortila_black"
#define BACKPACK_AT "UK3CB_B_Invisible"
#define BACKPACK_MEDIC "UK3CB_B_Invisible"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_CIVILIANDESERT_2020 {
  author = "Banks";
  description = "Civilians (Desert): For Resistance/Rebel forces in a desert climate.";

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
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
