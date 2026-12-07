#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_CSAT_N_O_U_CombatUniform", "UK3CB_CSAT_N_O_U_CombatUniform_Shortsleeve"
#define UNIFORM_CREW "UK3CB_ION_B_U_H_Pilot_Uniform_01_URB"
#define UNIFORM_LEADER UNIFORM

#define VEST "UK3CB_CSAT_N_O_V_Carrier_Rig_Light", "UK3CB_CSAT_N_O_V_Carrier_Rig_Compact", "UK3CB_CSAT_N_O_V_Carrier_Rig_CQB"
#define VEST_LEADER VEST
#define VEST_AR VEST
#define VEST_MEDIC "UK3CB_CSAT_N_O_V_Carrier_Rig_Heavy_Med"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST
#define VEST_GREN VEST

#define HELMET "UK3CB_ANP_B_H_6b27m_ess_GREY", "UK3CB_ANP_B_H_6b27m_ess_bala_GREY"
#define HELMET_CMDR "UK3CB_CSAT_CHI_H_Beret"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN HELMET
#define HELMET_PILOT "rhsusf_hgu56p_white"

#define BACKPACK "UK3CB_CSAT_N_O_B_ASS"
#define BACKPACK_RADIO "UK3CB_B_B_Backpack_Radio_Chem"
#define BACKPACK_AR "UK3CB_CSAT_N_O_B_ENG"
#define BACKPACK_AT BACKPACK_AR
#define BACKPACK_MEDIC BACKPACK_AR
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_CHINAURBAN_2020 {
  author = "Banks";
  description = "Chinese-style Urban Uniform";

  class BASE {
    uniform[] = {UNIFORM};
    vest[] = {VEST};
    headgear[] = {HELMET};
    backpack[] = {BACKPACK};
  };

  class RI : BASE {};

  class TL : BASE {
    uniform[] = {UNIFORM_LEADER};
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
