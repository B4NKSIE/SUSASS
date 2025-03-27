#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_FIA_B_U_M10_CombatUniform_WDL01_WDL02_01"

#define VEST "UK3CB_UN_B_V_6b23_ml_01"
#define VEST_LEADER "UK3CB_UN_B_V_6b23_ML_6sh92_radio"
#define VEST_AR "UK3CB_UN_B_V_6b23_vydra_3m"
#define VEST_MEDIC "UK3CB_UN_B_V_6b23_medic"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "rhssaf_helmet_m97_nostrap_blue", "rhssaf_helmet_m97_nostrap_blue_tan_ess", "rhssaf_helmet_m97_nostrap_blue_tan_ess_bare", "UK3CB_UN_B_H_6b27m_Cov", "UK3CB_UN_B_H_6b27m", "UK3CB_UN_B_H_6b27m_ESS_Cov",
#define HELMET_CMDR "UK3CB_UN_B_H_Beret_Off"
#define HELMET_RECON "UK3CB_TKA_B_H_BoonieHat_WDL"
#define HELMET_CREWMAN "UK3CB_H_Crew_Helmet"
#define HELMET_PILOT "H_PilotHelmetFighter_B"

#define BACKPACK "B_Kitbag_cbr"
#define BACKPACK_RADIO "TFAR_rt1523g_big_bwmod"
#define BACKPACK_AR "B_Carryall_cbr"
#define BACKPACK_AT "B_Carryall_cbr"
#define BACKPACK_MEDIC "B_FieldPack_cbr"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_NATO_UNWOODLAND_2010 {
  author = "Banks";
  description = "UN Peacekeepers: Woodland Camoflage";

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
    vest[] = {VEST_AR};
  };

  class MG : MGA {
    backpack[] = {BACKPACK_AR};
    vest[] = {VEST_AR};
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
    uniform[] = {"UK3CB_MDF_B_U_CombatUniform_Ghillie_CE"};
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
