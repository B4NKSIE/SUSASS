#include "..\undef.hpp" // Reset defines

// Base
#define UNIFORM "U_NORTH_NOR_I_Uniform"
#define VEST "V_NORTH_Nor_Belt_Krag"
#define HELMET "H_NORTH_Helmet_Nor_M1931_3"
#define BACKPACK "NORTH_nor_Telemark"

// Company Command and Platoon Leaders
#define UNIFORM_PL "U_NORTH_NOR_I_W_Greatcoat_14_CPT"
#define VEST_PL "V_NORTH_FIN_Generic_1"
#define HELMET_CMDR "H_NORTH_NOR_Kepi_Kaptein"
#define BACKPACK_RADIO "NORTH_nor_Telemark" // had to put in a non-radio backpack to make it work. 

// Sargeants
#define UNIFORM_SGT "U_NORTH_NOR_I_W_Greatcoat_14_2NDLT"
#define VEST_SGT VEST_PL

// Squad Leaders
#define UNIFORM_SL "U_NORTH_NOR_I_W_Greatcoat_14_Sergeant"
#define VEST_SL VEST_PL
#define HELMET_SL "H_NORTH_NOR_Kepi_Sersjant"

// Crewmen
#define UNIFORM_CREWMAN UNIFORM
#define VEST_CREWMAN VEST 
#define HELMET_CREWMAN "H_LIB_SOV_TankHelmet"
#define BACKPACK_CREWMAN BACKPACK_RADIO

// Pilots
#define UNIFORM_PILOT UNIFORM
#define VEST_PILOT VEST 
#define HELMET_PILOT "H_LIB_US_Helmet_Pilot_Respirator_Glasses_Up"
#define BACKPACK_PILOT "fow_b_parachute"

// Autoriflemen, Machine Gunners (backpack) and AAR Assistants
#define VEST_AR "V_LIB_SOV_RAZV_MGBelt_Kit"
#define BACKPACK_AR "NORTH_nor_Telemark"

// Machine Gunners (vest) and MG Assistants
#define VEST_MG "V_LIB_SOV_RAZV_MGBelt_Kit"
#define BACKPACK_MG "NORTH_nor_Telemark"

// Medics
#define VEST_MEDIC "V_NORTH_FIN_Generic_4"
#define BACKPACK_MEDIC "rhs_medic_bag"

// Combat Engineers
#define VEST_CE "V_LIB_GER_PioneerVest"
#define BACKPACK_CE "NORTH_nor_Telemark"

// AT
#define BACKPACK_AT "NORTH_nor_Telemark"

// AT Assistants
#define BACKPACK_AAT "NORTH_nor_Telemark"

// Marksmen
#define HELMET_RECON ""

// Grenadier
#define VEST_GR  VEST


class WWII_UNI_NEUTRAL_NORWAY_EARLY_1940 {
  author = "Banks based on a kit by Mazz";
  description = "WWII: Norwegian Uniform";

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
    vest[] = {VEST_AR};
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

  class LAT : BASE {
  backpack[] = {BACKPACK_AT};
  };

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
