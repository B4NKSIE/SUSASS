#include "..\undef.hpp" // Reset defines

#define UNIFORM "fow_u_uk_parasmock"

#define VEST "fow_v_uk_para_base"
#define VEST_LEADER "fow_v_uk_para_base"
#define VEST_AR "fow_v_uk_para_base"
#define VEST_MEDIC "fow_v_uk_para_base"
#define VEST_CREWMAN VEST
#define VEST_PILOT VEST

#define HELMET "fow_h_uk_mk2_para_camo"
#define HELMET_CMDR "fow_h_uk_mk2_para_camo"
#define HELMET_RECON HELMET
#define HELMET_CREWMAN "fow_h_uk_beret_rtr_headset"
#define HELMET_PILOT "fow_h_us_flight_helmet"

#define BACKPACK "B_LIB_UK_HSack_Blanco_Cape"
#define BACKPACK_RADIO "fow_b_us_radio"
#define BACKPACK_AR "UK3CB_B_Invisible"
#define BACKPACK_AT "UK3CB_B_Invisible"
#define BACKPACK_MEDIC "UK3CB_B_Invisible"
#define BACKPACK_CREWMAN BACKPACK_RADIO
#define BACKPACK_PILOT BACKPACK_RADIO


class WW2_UNI_UK_PARATROOPER {
  author = "Sam";
  description = "WW2: UK Paratrooper";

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
