#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_MEI_B_U_Jeans_Tshirt_22", "UK3CB_ADM_B_U_Shirt_Pants_01_GRN_WDL", "UK3CB_ADM_B_U_Shirt_Pants_01_GRN_WDL_ALT", "UK3CB_ADM_B_U_Shirt_Pants_01_GRN_DDPM", "UK3CB_ADM_B_U_Shirt_Pants_01_BLU_WDL", "UK3CB_ADM_B_U_Shirt_Pants_01_BLU_WDL_ALT", "UK3CB_ADM_B_U_Shirt_Pants_01_BLU_DDPM"

#define VEST "UK3CB_LDF_B_V_Vest_KKZ10_OLI", "UK3CB_LDF_B_V_TL_Vest_KKZ10_OLI", "UK3CB_ADA_B_V_MBAV_OLI", "V_TacVest_oli", "UK3CB_ANP_B_V_GA_HEAVY_TAN", "UK3CB_ION_B_V_BRN_01", "UK3CB_ION_B_V_TL_BRN_01"
#define VEST_LEADER VEST 
#define VEST_AR VEST 
#define VEST_MEDIC VEST 
#define VEST_CREWMAN VEST 
#define VEST_PILOT VEST 

#define HELMET "UK3CB_H_MilCap_WDL_01", "UK3CB_H_MilCap_WDL_02", "UK3CB_H_MilCap_WDL_03", "H_Bandanna_khk_hs", "rhssaf_bandana_digital", "H_Bandanna_camo", "rhssaf_bandana_md2camo", "UK3CB_H_Woolhat_KHK", "UK3CB_CW_US_B_EARLY_H_BoonieHat_ERDL_02", "UK3CB_H_Cap_DPM_68", ""
#define HELMET_CMDR HELMET
#define HELMET_RECON HELMET
#define HELMET_CREWMAN HELMET
#define HELMET_PILOT "rhsusf_hgu56p_mask_green", "rhsusf_hgu56p_visor_mask_green"

#define BACKPACK "UK3CB_B_Invisible"
#define BACKPACK_RADIO "UK3CB_CW_SOV_O_LATE_B_ASS_BERGEN_Radio"
#define BACKPACK_AR "rhs_tortila_black"
#define BACKPACK_AT "UK3CB_B_Invisible"
#define BACKPACK_MEDIC "UK3CB_B_Invisible"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_MERCENARIES_2020 {
  author = "Banks";
  description = "Mercenaries: Guns for Hire Uniform";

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
