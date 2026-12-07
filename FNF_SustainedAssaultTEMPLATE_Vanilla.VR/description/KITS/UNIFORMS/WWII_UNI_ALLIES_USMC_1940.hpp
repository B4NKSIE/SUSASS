#include "..\undef.hpp" // Reset defines

// Base
#define UNIFORM "fow_u_usmc_p41_02_private"
#define VEST "fow_v_usmc_garand"
#define HELMET "fow_h_usmc_m1_camo_01"
#define BACKPACK "fow_b_usmc_m1928_02"

// Company Command and Platoon Leaders
#define UNIFORM_PL UNIFORM
#define VEST_PL "V_LIB_US_Assault_Vest_Light"
#define HELMET_CMDR HELMET
#define BACKPACK_RADIO "fow_b_us_radio_scr"

// Sergeants
#define UNIFORM_SGT UNIFORM
#define VEST_SGT "V_LIB_US_Assault_Vest_Light"

// Squad Leaders
#define UNIFORM_SL UNIFORM
#define VEST_SL "V_LIB_US_Assault_Vest_Light"
#define HELMET_SL HELMET

// Crewmen
#define UNIFORM_CREWMAN "U_LIB_US_Tank_Crew"
#define VEST_CREWMAN "V_LIB_US_Vest_45"
#define HELMET_CREWMAN HELMET
#define BACKPACK_CREWMAN BACKPACK_RADIO

// Pilots
#define UNIFORM_PILOT "U_LIB_US_Pilot"
#define VEST_PILOT "V_LIB_US_LifeVest"
#define HELMET_PILOT "H_LIB_US_Helmet_Pilot"
#define BACKPACK_PILOT "fow_b_parachute"

// Autoriflemen, Machine Gunners (backpack) and AAR Assistants
#define VEST_AR "fow_v_usmc_bar"
#define BACKPACK_AR BACKPACK

// Machine Gunners (vest) and MG Assistants
#define VEST_MG "fow_v_us_ab_asst_mg"
#define BACKPACK_MG "B_LIB_US_M36_Rocketbag_Empty"

// Medics
#define VEST_MEDIC "fow_v_us_medic"
#define BACKPACK_MEDIC "B_LIB_US_M36_Rocketbag_Empty"

// Combat Engineers
#define VEST_CE VEST
#define BACKPACK_CE "B_LIB_US_M36_Rocketbag_Empty"

// AT
#define BACKPACK_AT "B_LIB_US_M36_Rocketbag_Empty"

// AT Assistants
#define BACKPACK_AAT "B_LIB_US_M36_Rocketbag_Empty"

// Marksmen
#define HELMET_RECON ""

// Grenadier
#define VEST_GR VEST


class WWII_UNI_ALLIES_USMC_1940 {
  author = "Mallens based on a kit by Mazz";
  description = "WWII: USMC Uniform";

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

  class GR : BASE {
	vest[] = {VEST_GR};
  };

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
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
