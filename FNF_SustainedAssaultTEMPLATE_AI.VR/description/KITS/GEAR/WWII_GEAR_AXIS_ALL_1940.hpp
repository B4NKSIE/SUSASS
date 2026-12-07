#include "..\undef.hpp" // Reset defines

// put all rifle weapons
#define RIFLE "fow_w_k98", "LIB_G43", "EAW_Type38_Base", "LIB_MP40", "EAW_MP28"
// put all mags for the weapons above -- only the compatible ones for the player's weapon will be given
#define RIFLE_MAG "LIB_5Rnd_792x57:15","LIB_10Rnd_792x57:10", "LIB_10Rnd_792x57_T:5","LIB_32Rnd_9x19:8","EAW_Type38_Magazine:15", "EAW_MP28_20_Magazine:8"
// give Riflemen extra mags
#define RIFLE_MAG_RI "LIB_5Rnd_792x57:8","LIB_10Rnd_792x57:10", "LIB_10Rnd_792x57_T:5","LIB_32Rnd_9x19:8","EAW_Type38_Magazine:15","EAW_MP28_20_Magazine:8"

#define RIFLE_CE "fow_w_M1912", "fow_w_ithaca37"
#define RIFLE_CE_MAG "fow_6Rnd_12G_Pellets:15", "fow_5Rnd_12G_Pellets:15"

#define SIDEARM "LIB_P38"
#define SIDEARM_MAG "LIB_8Rnd_9x19:2"

// put all GL weapons
#define RIFLE_GL "LIB_K98_Late_GW"
#define RIFLE_GL_MAG "LIB_5Rnd_792x57:8"

// UGL types - these should be classnames of items compatible with RIFLE_GL
// note: "type" here, if using a definition, MUST not have quotes around it. only the classname.
#define UGL_MAGS(_type,_count) _type##:##_count
#define UGL_FRAG LIB_1Rnd_G_SPRGR_30
#define UGL_SMOKEWHITE 1Rnd_Smoke_Grenade_shell
#define UGL_FLAREWHITE UGL_FlareWhite_F

// put all Carbine-style (shorter) weapons
#define CARBINE RIFLE
#define CARBINE_MAG RIFLE_MAG
#define CARBINE_MAG_RI RIFLE_MAG_RI
#define CARBINE_MAG_CREW "LIB_5Rnd_762x54:8"

#define SMG_RIFLE "LIB_M9130"
#define SMG_MAG "LIB_5Rnd_762x54:8"
#define SMG_MAG_CREW "LIB_5Rnd_762x54:8"

#define AR_RIFLE "fow_w_mp40"
#define AR_MAG "LIB_32Rnd_9x19:15"
#define AR_MAG_ASST "LIB_32Rnd_9x19:15"

#define AT_LAUNCHER FAUST(1)

#define MAT1_LAUNCHER SHRECK(2) 
#define MAT2_LAUNCHER SHRECK(2)

#define DM_RIFLE "LIB_M9130"
#define DM_MAG "LIB_5Rnd_762x54:8"
 
#define MMG_RIFLE "LIB_MG34"
#define MMG_MAG "LIB_50Rnd_792x57:8"
#define MMG_MAG_ASST "LIB_50Rnd_792x57:8"

#define SPOTTER_RIFLE "LIB_M9130"
#define SPOTTER_MAG "LIB_5Rnd_762x54:8"

#define SNP_RIFLE "LIB_M9130"
#define SNP_MAG "LIB_5Rnd_762x54:8"

// [player getVariable "phxLoadout", (configProperties [_cfgPath, "true", true]) apply {configName _x}]

class WWII_GEAR_AXIS_ALL_1940 {
  author = "Banks/Sam";
  description = "SUSASS WWII Axis Selector";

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
    magazines[] = {"LIB_Shg24:2", SMOKE_GRENADES};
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
      {{RIFLE},{RIFLE_MAG_RI}}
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
     weaponChoices[] = {
      {
        {RIFLE_CE},{RIFLE_CE_MAG}
      }
    };
    items[] += {};
    backpackItems[] += {CE_DETECTOR,CE_FORTIFYTOOL,SHOVEL};
    grenadeChoices[] = {{"2x Frag Grenades", "LIB_Shg24:2"},{"2x Molotov Cocktails", "NORTH_molotov:2"}};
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
