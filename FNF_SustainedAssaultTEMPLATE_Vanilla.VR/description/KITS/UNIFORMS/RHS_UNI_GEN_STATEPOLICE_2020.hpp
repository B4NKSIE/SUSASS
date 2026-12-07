#include "..\undef.hpp" // Reset defines

#define UNIFORM "UK3CB_APD_B_U_PoloShirt_Pants_02", "UK3CB_APD_B_U_PoloShirt_Pants_01", "UK3CB_APD_B_U_PoloShirt_Pants_OFF_02", "UK3CB_APD_B_U_PoloShirt_Pants_OFF_01"
#define UNIFORM_CREW "UK3CB_ION_B_U_H_Pilot_Uniform_01_URB"
#define UNIFORM_LEADER "UK3CB_CPD_B_U_Policeman_01"

#define VEST "UK3CB_V_Invisible_Plate"
#define VEST_LEADER "UK3CB_V_Invisible_Plate"
#define VEST_AR "UK3CB_V_MBAV_BLK"
#define VEST_MEDIC "UK3CB_V_MBAV_BLK"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST
#define VEST_GREN VEST

#define HELMET "", "UK3CB_H_Cap_APD", "UK3CB_H_Radio_Cap_APD", "UK3CB_H_Cap_Headset_APD"
#define HELMET_CMDR "UK3CB_TKP_O_H_Patrolcap_Off_Blk", "UK3CB_H_Police_Cap"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN HELMET
#define HELMET_PILOT "rhsusf_hgu56p_white"

#define BACKPACK "UK3CB_B_Invisible"
#define BACKPACK_RADIO "UK3CB_B_B_Backpack_Radio_Chem"
#define BACKPACK_AR "B_AssaultPack_blk"
#define BACKPACK_AT BACKPACK_AR
#define BACKPACK_MEDIC BACKPACK_AR
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_STATEPOLICE_2020 {
  author = "Banks";
  description = "State Police Uniform";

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
