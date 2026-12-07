#include "..\undef.hpp" // Reset defines

// Base
#define UNIFORM "U_NORTH_FIN_M36_Summertunic_INF_Private"
#define VEST "V_NORTH_FIN_Rifleman_5"
#define HELMET "H_NORTH_FIN_M18_Helmet_Winter", "H_NORTH_FIN_M18C_Helmet", "H_NORTH_FIN_M18_Helmet_Moss", "H_NORTH_FIN_M18_Helmet_Moss_2", "H_NORTH_FIN_M18_Helmet", "H_NORTH_FIN_M18_Helmet_2"
#define BACKPACK "NORHT_fin_LS26Bag"

// Company Command and Platoon Leaders
#define UNIFORM_PL "U_NORTH_FIN_M36_Summertunic_INF_CPT"
#define VEST_PL "V_NORTH_FIN_Officer_4"
#define HELMET_CMDR "H_NORTH_FIN_M39_summercap_officer_INF"
#define BACKPACK_RADIO "NORTH_nor_Telemark"  //had to put in a non-radio backpack to make it work. 

// Sergeants
#define UNIFORM_SGT "U_NORTH_FIN_M36_Summertunic_INF_1stLT"
#define VEST_SGT VEST_PL

// Squad Leaders
#define UNIFORM_SL "U_NORTH_FIN_M36_Summertunic_INF_1stLT"
#define VEST_SL VEST_PL
#define HELMET_SL HELMET

// Crewmen
#define UNIFORM_CREWMAN "U_NORTH_FIN_Overalls_2"
#define VEST_CREWMAN VEST 
#define HELMET_CREWMAN "H_NORTH_FIN_Tankerhelmet_leather_dustgoggles"
#define BACKPACK_CREWMAN BACKPACK_RADIO

// Pilots
#define UNIFORM_PILOT UNIFORM
#define VEST_PILOT VEST 
#define HELMET_PILOT "H_LIB_US_Helmet_Pilot_Respirator_Glasses_Up"
#define BACKPACK_PILOT "fow_b_parachute"

// Autoriflemen, Machine Gunners (backpack) and AAR Assistants
#define VEST_AR VEST
#define BACKPACK_AR "NORTH_nor_Telemark"

// Machine Gunners (vest) and MG Assistants
#define VEST_MG "V_LIB_SOV_RAZV_MGBelt_Kit"
#define BACKPACK_MG "NORTH_nor_Telemark"

// Medics
#define VEST_MEDIC "V_NORTH_FIN_Generic_4"
#define BACKPACK_MEDIC "rhs_medic_bag"
#define UNIFORM_MEDIC "U_NORTH_FIN_M36_Summertunic_INF_Private_1CL_2"


// Combat Engineers
#define VEST_CE "V_LIB_SOV_RAZV_MGBelt_Kit"
#define BACKPACK_CE "NORTH_fin_Sipuli"

// AT
#define BACKPACK_AT "B_LIB_GER_Panzer_Empty"

// AT Assistants
#define BACKPACK_AAT "B_LIB_GER_Panzer_Empty"

// Marksmen
#define HELMET_RECON ""

// Grenadier
#define VEST_GR  VEST


class WWII_UNI_NEUTRAL_FINLAND_SUMMER_1940 {
  author = "Banks based on a kit by Mazz";
  description = "WWII: Finland Early Summer Uniform";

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
	uniform[] = {UNIFORM_MEDIC};
  };
};
