#include "..\undef.hpp" // Reset defines

#define UNIFORM "rhs_uniform_cu_ucp_101st", "rhs_uniform_cu_ucp_82nd"
#define UNIFORM_CREW "UK3CB_ION_B_U_H_Pilot_Uniform_01_URB"
#define UNIFORM_LEADER UNIFORM

#define VEST "rhsusf_iotv_ucp_Rifleman", "rhsusf_iotv_ucp_Teamleader"
#define VEST_LEADER VEST
#define VEST_AR VEST
#define VEST_MEDIC "rhsusf_iotv_ucp_Medic"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST
#define VEST_GREN VEST

#define HELMET "rhsusf_ach_helmet_ucp_alt", "rhsusf_ach_helmet_ESS_ucp_alt", "rhsusf_ach_helmet_headset_ucp_alt"
#define HELMET_CMDR "rhssaf_beret_para"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN HELMET
#define HELMET_PILOT "rhsusf_hgu56p_white"

#define BACKPACK "rhsusf_assault_eagleaiii_ucp"
#define BACKPACK_RADIO "UK3CB_B_B_Backpack_Radio_Chem"
#define BACKPACK_AR BACKPACK
#define BACKPACK_AT BACKPACK_AR
#define BACKPACK_MEDIC BACKPACK_AR
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class RHS_UNI_GEN_USAIRBOURNE_2020 {
  author = "Banks";
  description = "US Airborne Uniform";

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
