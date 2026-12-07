#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_LIB_GER_Soldier3_w", "U_LIB_GER_Soldier_camo_w", "U_LIB_GER_Scharfschutze_w", "U_LIB_GER_Scharfschutze_2_w"
#define UNIFORM_PL UNIFORM
#define UNIFORM_SGT UNIFORM
#define UNIFORM_SL UNIFORM
#define UNIFORM_CREWMAN "U_LIB_GER_Tank_crew_private"
#define UNIFORM_PILOT "U_LIB_GER_Oberschutze"
#define UNIFORM_MEDIC UNIFORM


#define VEST "V_LIB_GER_VestKar98"
#define VEST_PL "V_LIB_GER_VestMP40"
#define VEST_SGT "V_LIB_GER_VestMP40"
#define VEST_SL "V_LIB_GER_VestMP40"
#define VEST_AR "V_LIB_GER_VestMP40"
#define VEST_MG "V_LIB_GER_VestMG"
#define VEST_MEDIC "V_LIB_GER_PioneerVest"
#define VEST_CE "V_LIB_GER_PioneerVest"
#define VEST_CREWMAN "V_LIB_GER_FSJ_VestKar98"
#define VEST_PILOT "V_LIB_GER_FSJ_VestKar98"

#define HELMET "H_LIB_GER_Helmet_w", "H_LIB_GER_Helmet_Glasses_w", "H_LIB_GER_Helmet_ns_w"
#define HELMET_CMDR "fow_h_ger_officer_cap"
#define HELMET_SL "fow_h_ger_m38_feldmutze"
#define HELMET_RECON ""
#define HELMET_CREWMAN "H_LIB_GER_TankPrivateCap"
#define HELMET_PILOT "H_LIB_GER_LW_PilotHelmet"

#define BACKPACK "B_LIB_GER_Tonister34_cowhide"
#define BACKPACK_RADIO "fow_b_torn_radio"
#define BACKPACK_AR "B_LIB_GER_SapperBackpack_empty"
#define BACKPACK_MG "NORTH_nor_Telemark"
#define BACKPACK_AT "B_LIB_GER_Panzer_Empty"
#define BACKPACK_AAT "B_LIB_GER_Panzer_Empty"
#define BACKPACK_MEDIC "rhs_medic_bag"//"B_LIB_GER_MedicBackpack_Empty"
#define BACKPACK_CE "NORTH_nor_Telemark"//"B_LIB_GER_SapperBackpack_empty"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT "fow_b_parachute"


class WWII_UNI_AXIS_GERMANY_WINTER_1940 {
  author = "Banks based on a kit by Mazz";
  description = "WWII: Wehrmacht Winter Uniform";

  class BASE {
    uniform[] = {UNIFORM};
    vest[] = {VEST};
    headgear[] = {HELMET};
    backpack[] = {BACKPACK};
  };

  class RI : BASE {};

  class PL : BASE {
    uniform[] = {UNIFORM_PL};
    vest[] = {VEST_PL};
    headgear[] = {HELMET_CMDR};
    backpack[] = {BACKPACK_RADIO};
  };

  class SL : BASE {
    uniform[] = {UNIFORM_SL};
    vest[] = {VEST_SL};
    headgear[] = {HELMET_SL};
    backpack[] = {BACKPACK_RADIO};
  };

  class SGT : SL {
    uniform[] = {UNIFORM_SGT};
    vest[] = {VEST_SGT};
    backpack[] = {BACKPACK_RADIO};
  };

  class TL : SL {};
  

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
    vest[] = {VEST_MG};
    backpack[] = {BACKPACK_MG};
  };

  class MG : MGA {
    vest[] = {VEST_MG};
    backpack[] = {BACKPACK_AR};
  };

  class CE : BASE {
    vest[] = {VEST_CE};
    backpack[] = {BACKPACK_CE};
  };

  class LAT : BASE {};

  class MAT1 : BASE {
    backpack[] = {BACKPACK_AT};
  };

  class MATA1 : BASE {
    backpack[] = {BACKPACK_AAT};
  };

  class MATA2 : MATA1 {};
  class MAT2 : MAT1 {};

  class RIS : BASE {
    headgear[] = {HELMET_RECON};
  };

  class DM : BASE {};

  class SNP : BASE {
    headgear[] = {HELMET_RECON};
    uniform[] = {UNIFORM};
  };

  class CR : BASE {
    uniform[] = {UNIFORM_CREWMAN};
    vest[] = {VEST_CREWMAN};
    headgear[] = {HELMET_CREWMAN};
  };

  class CRL : CR {
    backpack[] = {BACKPACK_CREWMAN};
    
  };

  class PI : BASE {
    vest[] = {VEST_PILOT};
    headgear[] = {HELMET_PILOT};
    backpack[] = {BACKPACK_RADIO};
	uniform[] = {UNIFORM_PILOT};
  };

  class MED : BASE {
    uniform[] = {UNIFORM_MEDIC};
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
