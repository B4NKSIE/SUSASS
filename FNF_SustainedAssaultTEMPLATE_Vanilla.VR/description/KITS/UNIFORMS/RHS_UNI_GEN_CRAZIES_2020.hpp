#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_OrestesBody", "UK3CB_CHC_C_U_DOC_01", "UK3CB_NAP_B_U_Pilot_FLK", "UK3CB_CHC_C_U_Overall_03", "U_C_Poloshirt_salmon", "U_I_ParadeUniform_01_AAF_decorated_F", "UK3CB_ADC_C_Pants_U_16", "UK3CB_ION_B_U_SF_Uniform_Jeans_Tshirt_05_URB", "UK3CB_ION_B_U_SF_Uniform_Jeans_Tshirt_04_URB", "UK3CB_ION_B_U_SF_Uniform_Jeans_Tshirt_08_URB"
#define UNIFORM_CREW UNIFORM 
#define UNIFORM_LEADER UNIFORM

#define VEST "UK3CB_V_Invisible_Plate"
#define VEST_LEADER VEST
#define VEST_AR VEST
#define VEST_MEDIC VEST
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST
#define VEST_GREN VEST

#define HELMET "", "UK3CB_H_Ushanka_Cap_01", "rhsgref_helmet_M1_bare", "rhsgref_helmet_m1942", "rhs_headband", "H_Hat_grey", "UK3CB_H_Crew_Cap", "rhs_cossack_visor_cap", "rhs_xmas_antlers", "UK3CB_H_Ballistic_Mask_Clown", "UK3CB_H_Ballistic_Mask_Hand_White", "UK3CB_H_Ballistic_Mask_Smile", "UK3CB_H_Ballistic_Mask_Skull"
#define HELMET_CMDR ""
#define HELMET_RECON HELMET
#define HELMET_CREWMAN HELMET
#define HELMET_PILOT ""

#define BACKPACK "UK3CB_B_Invisible"
#define BACKPACK_RADIO "UK3CB_B_B_Backpack_Radio_Chem"
#define BACKPACK_AR "UK3CB_ION_B_B_ENG_WIN"
#define BACKPACK_AT BACKPACK_AR
#define BACKPACK_MEDIC BACKPACK_AR
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_CRAZIES_2020 {
  author = "Banks";
  description = "Post-Apocalyptic Gang Uniform";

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
