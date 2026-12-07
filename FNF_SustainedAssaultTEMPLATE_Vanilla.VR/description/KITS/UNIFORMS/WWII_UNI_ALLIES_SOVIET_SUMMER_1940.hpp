#include "..\undef.hpp" // Reset defines

// Base
#define UNIFORM "U_LIB_SOV_Efreitor_summer"
#define VEST "V_LIB_SOV_RA_MosinBelt"
#define HELMET "H_LIB_SOV_RA_Helmet"
#define BACKPACK "B_LIB_SOV_RA_Rucksack_Green"

// Company Command and Platoon Leaders
#define UNIFORM_PL "U_LIB_SOV_Kapitan_summer"
#define VEST_PL "V_LIB_SOV_RAZV_MGBelt_Kit"
#define HELMET_CMDR "H_LIB_SOV_RA_OfficerCap"
#define BACKPACK_RADIO "B_LIB_SOV_RA_Radio"

// Sergeants
#define UNIFORM_SGT "U_LIB_SOV_Starshina"
#define VEST_SGT "V_LIB_SOV_RAZV_MGBelt_Kit"

// Squad Leaders
#define UNIFORM_SL "U_LIB_SOV_Sergeant"
#define VEST_SL "V_LIB_SOV_RAZV_MGBelt_Kit"
#define HELMET_SL "H_LIB_SOV_RA_PrivateCap"

// Crewmen
#define UNIFORM_CREWMAN "U_LIB_SOV_Tank_ryadovoi"
#define VEST_CREWMAN "V_LIB_SOV_RAZV_MGBelt_Kit"
#define HELMET_CREWMAN "H_LIB_SOV_TankHelmet"
#define BACKPACK_CREWMAN BACKPACK_RADIO

// Pilots
#define UNIFORM_PILOT "U_LIB_SOV_Pilot"
#define VEST_PILOT "V_LIB_SOV_RAZV_MGBelt_Kit"
#define HELMET_PILOT "H_LIB_SOV_PilotHelmet"
#define BACKPACK_PILOT "fow_b_parachute"

// Autoriflemen, Machine Gunners (backpack) and AAR Assistants
#define VEST_AR "V_LIB_SOV_RA_PPShBelt"
#define BACKPACK_AR "B_LIB_SOV_RA_Rucksack_Gas_Kit_Green"

// Machine Gunners (vest) and MG Assistants
#define VEST_MG "V_LIB_SOV_RA_MGBelt_Kit"
#define BACKPACK_MG "UK3CB_CW_SOV_O_EARLY_B_Sidor_RIF"

// Medics
#define VEST_MEDIC "V_LIB_SOV_RAZV_MGBelt_Kit"
#define BACKPACK_MEDIC "UK3CB_KDF_B_B_Sidor_MD_OLI"

// Combat Engineers
#define VEST_CE "V_LIB_SOV_RA_MGBelt_Kit"
#define BACKPACK_CE "UK3CB_KDF_B_B_Sidor_RIF_OLI"

// AT
#define BACKPACK_AT "NORTH_SOV_Plash"

// AT Assistants
#define BACKPACK_AAT "NORTH_SOV_Plash"

// Marksmen
#define HELMET_RECON ""

// Grenadier
#define VEST_GR  "V_LIB_SOV_RA_MGBelt_Kit"


class WWII_UNI_ALLIES_SOVIET_SUMMER_1940 {
  author = "Banks based on a kit by Mazz";
  description = "WWII: Soviet Union Summer Uniform";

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
