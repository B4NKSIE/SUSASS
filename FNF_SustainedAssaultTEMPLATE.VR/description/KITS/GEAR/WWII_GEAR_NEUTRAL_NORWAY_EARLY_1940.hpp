#include "..\undef.hpp" // Reset defines

// put all rifle weapons
#define RIFLE "NORTH_nor_krag1894"
// put all mags for the weapons above -- only the compatible ones for the player's weapon will be given
#define RIFLE_MAG "NORTH_5Rnd_krag_bullets:7", "NORTH_5Rnd_krag_bullets:8"
// give Riflemen extra mags
#define RIFLE_MAG_RI "NORTH_5Rnd_krag_bullets:21"

#define SIDEARM "NORTH_M1914"
#define SIDEARM_MAG "NORTH_7Rnd_M1914_mag:2"

// put all GL weapons
#define RIFLE_GL "NORTH_nor_smle"
#define RIFLE_GL_MAG "NORTH_10Rnd_SMLE_mag:8"

// UGL types - these should be classnames of items compatible with RIFLE_GL
// note: "type" here, if using a definition, MUST not have quotes around it. only the classname.
//#define UGL_MAGS(_type,_count) _type##:##_count
//#define UGL_FRAG LIB_1Rnd_G_SPRGR_30
//#define UGL_SMOKEWHITE 1Rnd_Smoke_Grenade_shell
//#define UGL_FLAREWHITE UGL_FlareWhite_F

// put all Carbine-style (shorter) weapons
//#define CARBINE "rhs_weap_m4a1_carryhandle"
//#define CARBINE_MAG RIFLE_MAG
//#define CARBINE_MAG_RI RIFLE_MAG_RI
//#define CARBINE_MAG_CREW "rhs_mag_30Rnd_556x45_M855A1_Stanag:4","rhs_mag_30Rnd_556x45_M855A1_Stanag_Tracer_Red:2"

#define SMG_RIFLE "NORTH_sten"
#define SMG_MAG "NORTH_32rnd_sten_mag:8"
#define SMG_MAG_CREW "NORTH_32rnd_sten_mag:4"

#define AR_RIFLE "NORTH_Madsen1914"
#define AR_MAG "NORTH_30rnd_Madsen1914_mag:15"
#define AR_MAG_ASST "NORTH_30rnd_Madsen1914_mag:15"

#define AT_LAUNCHER FAUST(1)  //Not used in this kit

#define MAT1_LAUNCHER NONE(1)
#define MAT2_LAUNCHER NONE(1)

#define DM_RIFLE "NORTH_nor_krag1894_optics"
#define DM_MAG RIFLE_MAG

#define MMG_RIFLE "NORTH_Madsen1922"
#define MMG_MAG "NORTH_25rnd_Madsen1922_mag:15"
#define MMG_MAG_ASST "NORTH_25rnd_Madsen1922_mag:15"

#define SPOTTER_RIFLE "LIB_M9130"
#define SPOTTER_MAG "LIB_5Rnd_762x54:8"

#define SNP_RIFLE "NORTH_nor_krag1894_optics"
#define SNP_MAG RIFLE_MAG

// [player getVariable "phxLoadout", (configProperties [_cfgPath, "true", true]) apply {configName _x}]

class WWII_GEAR_NEUTRAL_NORWAY_EARLY_1940 {
  author = "Banks based on a kit by Mazz";
  description = "WWII: Norwegian Weapons";

  class BASE {
    backpackItems[] = {};
    sidearms[] = {
      {{SIDEARM},{SIDEARM_MAG}}
    };
    weaponChoices[] = {
      {{RIFLE},{RIFLE_MAG}}
    };
    launchers[] = {};
    defaultMAT[] = {};
    magazines[] = {"NORTH_NOR_IMPROV_GRENADE:2", SMOKE_GRENADES};
    items[] = {TOOLS,GRUNT_MEDICAL};
    linkedItems[] = {"ItemMap","ItemCompass","ItemWatch"};
    attachments[] = {};
    launcherAttachments[] = {};
    explosiveChoices[] = {};
    grenadeChoices[] = {};
    giveSideKey = 0; // 0 for no key, 1 for side key, 2 for GLOBAL key
    giveSilencer = 0; // 0 for no silencer, 1 to equip silencer on primary weapon
    giveSRRadio = 0;
    giveLRRadio = 0;
  };

  class RI : BASE {
    weaponChoices[] = {
      {{RIFLE},{RIFLE_MAG_RI}}
    };
  };

  class TL : BASE {
    weaponChoices[] = {
      {{RIFLE},{RIFLE_MAG}}, {{SMG_RIFLE},{SMG_MAG}}
    };
    magazines[] += {
      LEADER_SMOKES
    };
    linkedItems[] += {"LIB_Binocular_SU"};
    giveSideKey = 1;
    giveLRRadio = 1;
  };

  class SL : TL {};

  class PL : TL {};

  class ARA : BASE {
    backpackItems[] += {AR_MAG_ASST};
  };
  class AB: BASE {};
  class AR : BASE {
    weapons[] = {AR_RIFLE};
    weaponChoices[] = {
      {{AR_RIFLE},{AR_MAG}}
    };
    attachments[] = {};
  };

  class GR : BASE {
    weaponChoices[] = {
      {
        {RIFLE_GL},{RIFLE_GL_MAG}
      }
    };
	magazines[] += {
      "NORTH_NOR_IMPROV_GRENADE:8"
    };
  };

  class SGT : TL {
    weaponChoices[] = {
      {
        {RIFLE_GL},{RIFLE_GL_MAG}
      }
    };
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
    items[] += {CE_TRIGGER,CE_DEFUSE};
    backpackItems[] += {CE_DETECTOR,CE_FORTIFYTOOL,SHOVEL};
    explosiveChoices[] = {{CE_SATCHEL},{CE_MINEAP},{CE_MINEAT},{CE_DEMOCHARGE}};
    grenadeChoices[] = {{"2x Frag Grenades", "NORTH_NOR_IMPROV_GRENADE:2"},{"2x Molotov Cocktails", "NORTH_molotov:2"}};
  };

  class LAT : BASE {
    	magazines[] += {
      "NORTH_Kasapanos4kg_mag:1"
    };
  };

  class MATA1 : BASE {
    defaultMAT[] = {MAT1_LAUNCHER};
	 magazines[] += {
      "NORTH_Kasapanos4kg_mag:3"
    };
  };
  class MAT1 : MATA1 {
  };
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
      {{SMG_RIFLE},{SMG_MAG_CREW}}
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
