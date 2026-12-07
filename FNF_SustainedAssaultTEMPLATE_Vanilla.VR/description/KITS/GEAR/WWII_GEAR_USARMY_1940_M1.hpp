#include "..\undef.hpp" // Reset defines

// put all rifle weapons
#define RIFLE "fow_w_m1_carbine"
// put all mags for the weapons above -- only the compatible ones for the player's weapon will be given
#define RIFLE_MAG "LIB_15Rnd_762x33:8", "LIB_15Rnd_762x33_t:3"
// give Riflemen extra mags
#define RIFLE_MAG_RI "LIB_15Rnd_762x33:10", "LIB_15Rnd_762x33_t:5"

#define SIDEARM "fow_w_m1911"
#define SIDEARM_MAG "fow_7Rnd_45acp:2"

// put all GL weapons
#define RIFLE_GL "fow_w_m1_garand"
#define RIFLE_GL_MAG "fow_8Rnd_762x63:13"

// UGL types - these should be classnames of items compatible with RIFLE_GL
// note: "type" here, if using a definition, MUST not have quotes around it. only the classname.
#define UGL_MAGS(_type,_count) _type##:##_count
#define UGL_FRAG fow_1Rnd_m9a1
#define UGL_SMOKEWHITE 1Rnd_Smoke_Grenade_shell
#define UGL_FLAREWHITE UGL_FlareWhite_F

// put all Carbine-style (shorter) weapons
#define CARBINE "LIB_M1A1_Thompson"
#define CARBINE_MAG "fow_30Rnd_45acp:9"
#define CARBINE_MAG_RI "fow_30Rnd_45acp:9"
#define CARBINE_MAG_CREW "fow_30Rnd_45acp:9"

#define SMG_RIFLE "LIB_M9130"
#define SMG_MAG "LIB_5Rnd_762x54:8"
#define SMG_MAG_CREW "LIB_5Rnd_762x54:8"

#define AR_RIFLE "fow_w_m1918a2"
#define AR_MAG "fow_20Rnd_762x63:10"
#define AR_MAG_ASST "fow_20Rnd_762x63:10"

#define AT_LAUNCHER PIAT(1)

#define MAT1_LAUNCHER PIAT(2)
#define MAT2_LAUNCHER PIAT(2)

#define DM_RIFLE "LIB_M9130"
#define DM_MAG "LIB_5Rnd_762x54:8"

#define MMG_RIFLE "fow_w_m1919a6"
#define MMG_MAG "fow_50Rnd_762x63:8"
#define MMG_MAG_ASST "fow_50Rnd_762x63:8"

#define SPOTTER_RIFLE "LIB_M9130"
#define SPOTTER_MAG "LIB_5Rnd_762x54:8"

#define SNP_RIFLE "LIB_M9130"
#define SNP_MAG "LIB_5Rnd_762x54:8"

// [player getVariable "phxLoadout", (configProperties [_cfgPath, "true", true]) apply {configName _x}]

class WWII_GEAR_USARMY_1940_M1 {
  author = "Banks";
  description = "SUSASS WWII US Army Kit";

  class BASE {
    backpackItems[] = {};
    sidearms[] = {
      {{SIDEARM},{SIDEARM_MAG}}
    };
    weaponChoices[] = {
      {{RIFLE},{RIFLE_MAG}},
      {{CARBINE},{CARBINE_MAG}}
    };
    launchers[] = {};
    defaultMAT[] = {};
    magazines[] = {BASE_GRENADES};
    items[] = {TOOLS,GRUNT_MEDICAL};
    linkedItems[] = {LINKED};
    attachments[] = {};
    launcherAttachments[] = {};
    explosiveChoices[] = {};
    grenadeChoices[] = {};
    giveSideKey = 0; // 0 for no key, 1 for side key, 2 for GLOBAL key
    giveSilencer = 0; // 0 for no silencer, 1 to equip silencer on primary weapon
    giveSRRadio = 1;
    giveLRRadio = 0;
  };

  class RI : BASE {
    weaponChoices[] = {
      {{RIFLE},{RIFLE_MAG_RI}},
      {{CARBINE},{CARBINE_MAG_RI}}
    };
  };

  class TL : BASE {
    weaponChoices[] = {
      {
        {RIFLE_GL},
        {
          RIFLE_GL_MAG
          //,
          //UGL_MAGS(UGL_FRAG,6),
          //UGL_MAGS(UGL_SMOKEWHITE,3),
          //UGL_MAGS(UGL_FLAREWHITE,3)
        }
      }
    };
    magazines[] += {
    LEADER_SMOKES
    };
    //items[] += {LEADER_TOOLS};
    //linkedItems[] += {VECTOR};
    giveSideKey = 1;
    giveLRRadio = 1;
  };

  class SL : TL {};
  class SGT : SL {};
  class PL : SGT {};

  class ARA : BASE {
    magazines[] += {AR_MAG_ASST};
  };
  class AR : ARA {
    weapons[] = {AR_RIFLE};
    weaponChoices[] = {
      {{AR_RIFLE},{AR_MAG}}
    };
    attachments[] = {};
  };

  class GR : BASE {
    weaponChoices[] = {
      {
        {RIFLE_GL},
        {
          RIFLE_GL_MAG,
          UGL_MAGS(UGL_FRAG,15),
          UGL_MAGS(UGL_SMOKEWHITE,6),
          UGL_MAGS(UGL_FLAREWHITE,2)
        }
      }
    };
  };

  class GRIR : BASE {
    weaponChoices[] = {
      {
        {RIFLE_GL},
        {
          RIFLE_GL_MAG,
          UGL_MAGS(UGL_FRAG,10),
          UGL_MAGS(UGL_SMOKEWHITE,4),
          UGL_MAGS(UGL_FLAREWHITE,2),
          UGL_MAGS(UGL_FLAREWHITE,2),
          UGL_MAGS(BASE_UGL_HUNTIR,4)
        }
      }
    };
    items[] += {HUNTIR_MONITOR};
  };

  class MGA : BASE {
    backpackItems[] += {MMG_MAG_ASST,TRIPOD,SHOVEL};
  };

  class MG : BASE {
    weaponChoices[] = {
      {{MMG_RIFLE},{MMG_MAG}}
    };
  };

  class CE : BASE {
    magazines[] = {SMOKE_GRENADES};
    items[] += {CE_TRIGGER,CE_DEFUSE};
    backpackItems[] += {CE_FORTIFYTOOL,SHOVEL};
    explosiveChoices[] = {{CE_SATCHEL},{CE_MINEAP},{CE_MINEAT},{CE_DEMOCHARGE}};
    grenadeChoices[] = {{CE_FRAG_GRENADES}};
  };

  class LAT : BASE {
    launchers[] = {AT_LAUNCHER};
  };

  class MATA1 : BASE {
    defaultMAT[] = {MAT1_LAUNCHER};
  };
  class MAT1 : MATA1 {};
  class MATA2 : BASE {
    defaultMAT[] = {MAT2_LAUNCHER};
  };
  class MAT2 : MATA2 {};

  class RIS : BASE {
    weaponChoices[] = {
      {{SPOTTER_RIFLE},{SPOTTER_MAG}}
    };
    backpackItems[] += {SPOTTER_TOOLS};
    giveSilencer = 1;
  };

  class DM : BASE {
    weaponChoices[] = {
      {{DM_RIFLE},{DM_MAG}}
    };
  };

  class SNP : BASE {
    weaponChoices[] = {
      {{SNP_RIFLE},{SNP_MAG}}
    };
    backpackItems[] += {SNIPER_TOOLS};
  };

  class CR : BASE {
    weaponChoices[] = {
      {{SMG_RIFLE},{SMG_MAG_CREW}},
      {{CARBINE},{CARBINE_MAG_CREW}}
    };
    giveSideKey = 1;
  };
  class CRL : CR {
    giveLRRadio = 1;
  };
  class PI : CR {
    giveLRRadio = 1;
  };

  class MED : BASE {
    backpackItems[] += {MEDIC_MEDICAL};
    magazines[] += {
      MEDIC_SMOKES
    };
  };
};
