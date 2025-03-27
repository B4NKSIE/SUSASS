#include "..\undef.hpp" // Reset defines

// Base
#define UNIFORM "fow_u_ija_type98_khakibrown"
#define VEST "fow_v_ija_rifle"
#define HELMET "fow_h_ija_type90"
#define BACKPACK "fow_b_ija_backpack"

// Company Command and Platoon Leaders
#define UNIFORM_PL UNIFORM
#define VEST_PL "fow_v_ija_nco"
#define HELMET_CMDR "fow_h_ija_fieldcap_officer"
#define BACKPACK_RADIO "B_LIB_GER_Radio"

// Sergeants
#define UNIFORM_SGT UNIFORM
#define VEST_SGT "fow_v_ija_nco"

// Squad Leaders
#define UNIFORM_SL UNIFORM
#define VEST_SL "fow_v_ija_nco"
#define HELMET_SL "fow_h_ija_fieldcap"

// Crewmen
#define UNIFORM_CREWMAN UNIFORM
#define VEST_CREWMAN VEST
#define HELMET_CREWMAN "fow_h_ija_tank_helmet"
#define BACKPACK_CREWMAN BACKPACK_RADIO

// Pilots
#define UNIFORM_PILOT "fow_u_ija_pilot"
#define VEST_PILOT "V_LIB_US_LifeVest"
#define HELMET_PILOT "fow_h_ija_flight_helmet"
#define BACKPACK_PILOT "fow_b_parachute"

// Autoriflemen, Machine Gunners (backpack) and AAR Assistants
#define VEST_AR "fow_v_ija_mg"
#define BACKPACK_AR BACKPACK

// Machine Gunners (vest) and MG Assistants
#define VEST_MG "fow_v_ija_mg"
#define BACKPACK_MG BACKPACK

// Medics
#define VEST_MEDIC "fow_v_ija_medic"
#define BACKPACK_MEDIC "B_LIB_GER_MedicBackpack_Empty"

// Combat Engineers
#define VEST_CE VEST
#define BACKPACK_CE "B_LIB_SOV_RA_Rucksack_Gas_Kit_Green"

// AT
#define BACKPACK_AT BACKPACK

// AT Assistants
#define BACKPACK_AAT BACKPACK

// Marksmen
#define HELMET_RECON ""

// Grenadier
#define VEST_GR VEST


class WWII_UNI_AXIS_JAPAN_1940 {
  author = "Mallens based on a kit by Mazz";
  description = "WWII: Japan Uniform";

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
