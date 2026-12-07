#include "..\undef.hpp" // Reset defines

#define UNIFORM "U_LIB_DAK_Soldier"

#define VEST "V_LIB_DAK_VestUnterofficer"
#define VEST_LEADER "V_LIB_DAK_VestUnterofficer"
#define VEST_AR "V_LIB_DAK_VestSTG"
#define VEST_MEDIC "V_LIB_DAK_VestUnterofficer"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "H_LIB_DAK_Helmet"
#define HELMET_CMDR "fow_h_ger_officer_cap"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "fow_h_ger_feldmutze_panzer"
#define HELMET_PILOT "H_LIB_GER_LW_PilotHelmet"

#define BACKPACK "fow_b_grenadebag"
#define BACKPACK_RADIO "fow_b_torn_radio"
#define BACKPACK_AR "UK3CB_B_Invisible"
#define BACKPACK_AT "UK3CB_B_Invisible"
#define BACKPACK_MEDIC "UK3CB_B_Invisible"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_GER_AFRICA {
  author = "Sam";
  description = "WW2: German Africa";

  class BASE {
    uniform[] = {UNIFORM};
    vest[] = {VEST};
    headgear[] = {HELMET};
    backpack[] = {BACKPACK};
  };

  class RI : BASE {};

  class TL : BASE {
    vest[] = {VEST_LEADER};
    backpack[] = {BACKPACK_RADIO};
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

  class GR : BASE {};

  class GRIR : BASE {};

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
  };

  class CR : BASE {
    uniform[] = {UNIFORM};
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
  };

  class MED : BASE {
    vest[] = {VEST_MEDIC};
    backpack[] = {BACKPACK_MEDIC};
  };
};
