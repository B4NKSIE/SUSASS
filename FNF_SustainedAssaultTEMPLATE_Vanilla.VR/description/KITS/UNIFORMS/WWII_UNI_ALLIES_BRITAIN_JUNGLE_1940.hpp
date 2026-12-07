#include "..\undef.hpp" // Reset defines

// Base
#define UNIFORM "fow_u_uk_bd40_seac_02_private"
#define VEST "fow_v_uk_base_green"
#define HELMET "fow_h_uk_mk2_net_camo"
#define BACKPACK "fow_b_uk_p37_blanco"

// Company Command and Platoon Leaders
#define UNIFORM_PL "fow_u_uk_bd40_seac_01_lieutenant"
#define VEST_PL "fow_v_uk_officer_green"
#define HELMET_CMDR "fow_h_uk_bp_beret"
#define BACKPACK_RADIO "fow_b_uk_p37_radio_blanco"

// Sergeants
#define UNIFORM_SGT "fow_u_uk_bd40_seac_01_sergeant"
#define VEST_SGT "fow_v_uk_sten_green"

// Squad Leaders
#define UNIFORM_SL "fow_u_uk_bd40_seac_01_sergeant"
#define VEST_SL "fow_v_uk_sten_green"
#define HELMET_SL "fow_h_uk_jungle_hat_01"

// Crewmen
#define UNIFORM_CREWMAN "fow_u_uk_bd40_seac_02_private"
#define VEST_CREWMAN "fow_v_uk_base_green"
#define HELMET_CREWMAN "H_LIB_UK_Beret_Tankist"
#define BACKPACK_CREWMAN BACKPACK_RADIO

// Pilots
#define UNIFORM_PILOT "U_LIB_UK_DenisonSmock"
#define VEST_PILOT "fow_v_us_45"
#define HELMET_PILOT "fow_h_us_flight_helmet"
#define BACKPACK_PILOT "fow_b_parachute"

// Autoriflemen, Machine Gunners (backpack) and AAR Assistants
#define VEST_AR VEST
#define BACKPACK_AR BACKPACK

// Machine Gunners (vest) and MG Assistants
#define VEST_MG VEST
#define BACKPACK_MG BACKPACK

// Medics
#define VEST_MEDIC VEST
#define BACKPACK_MEDIC BACKPACK

// Combat Engineers
#define VEST_CE VEST
#define BACKPACK_CE "fow_b_uk_bergenpack"

// AT
#define BACKPACK_AT "fow_b_uk_piat"

// AT Assistants
#define BACKPACK_AAT BACKPACK

// Marksmen
#define HELMET_RECON ""

// Grenadier
#define VEST_GR VEST


class WWII_UNI_ALLIES_BRITAIN_JUNGLE_1940 {
  author = "Mallens based on a kit by Mazz";
  description = "WWII: British Jungle Uniform";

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
