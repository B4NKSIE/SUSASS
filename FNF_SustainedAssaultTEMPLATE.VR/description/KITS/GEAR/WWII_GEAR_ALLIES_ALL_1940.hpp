#include "..\undef.hpp" // Reset defines

// put all rifle weapons
#define RIFLE "fow_w_leeenfield_no4mk1", "LIB_M1_Garand", "LIB_M1903A3_Springfield", "NORTH_nor_smle", "NORTH_SVT40", "EAW_Type24_Rifle_Base", "fow_w_sten_mk2", "EAW_MP28", "NORTH_M1928A1_Thompson"
// put all mags for the weapons above -- only the compatible ones for the player's weapon will be given
#define RIFLE_MAG "fow_10Rnd_303:15", "LIB_8Rnd_762x63:12","LIB_8Rnd_762x63_t:6", "LIB_5Rnd_762x63:15", "NORTH_10Rnd_SMLE_mag:15", "EAW_Hanyang88_Magazine:15", "fow_32Rnd_9x19_sten:8","EAW_MP28_20_Magazine:8","NORTH_30rnd_Thompson_mag:8", "NORTH_10rnd_SVT_mag:12"
// give Riflemen extra mags
#define RIFLE_MAG_RI "fow_10Rnd_303:15", "LIB_8Rnd_762x63:12","LIB_8Rnd_762x63_t:6", "NORTH_10Rnd_SMLE_mag:15", "EAW_Hanyang88_Magazine:15", "fow_32Rnd_9x19_sten:8","EAW_MP28_20_Magazine:8","NORTH_30rnd_Thompson_mag:8","NORTH_10rnd_SVT_mag:12"
#define SIDEARM "fow_w_webley"
#define SIDEARM_MAG "fow_6Rnd_455:2"

// put all GL weapons
#define RIFLE_GL RIFLE
#define RIFLE_GL_MAG RIFLE_MAG

// put all GL weapons
#define RIFLE_CE "fow_w_M1912", "fow_w_ithaca37"
#define RIFLE_CE_MAG "fow_6Rnd_12G_Pellets:15", "fow_5Rnd_12G_Pellets:15"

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

#define SMG_RIFLE "fow_w_sten_mk2"
#define SMG_MAG "fow_32Rnd_9x19_sten:8"
#define SMG_MAG_CREW "fow_32Rnd_9x19_sten:4"

#define AR_RIFLE "fow_w_bren"  
#define AR_MAG "fow_30Rnd_303_bren:15"
#define AR_MAG_ASST "fow_30Rnd_303_bren:15"

#define AT_LAUNCHER FAUST(1)  //Not used in this kit

#define MAT1_LAUNCHER PIAT(2,0)
#define MAT2_LAUNCHER PIAT(2,0)

#define DM_RIFLE "LIB_LeeEnfield_No4_Scoped"
#define DM_MAG "LIB_10Rnd_770x56:10"

#define MMG_RIFLE "fow_w_bren"
#define MMG_MAG "fow_30Rnd_303_bren:15"
#define MMG_MAG_ASST "fow_30Rnd_303_bren:15"

#define SPOTTER_RIFLE "LIB_M9130"
#define SPOTTER_MAG "LIB_5Rnd_762x54:8"

#define SNP_RIFLE "LIB_M9130PU"
#define SNP_MAG RIFLE_MAG

// [player getVariable "phxLoadout", (configProperties [_cfgPath, "true", true]) apply {configName _x}]

class WWII_GEAR_ALLIES_ALL_1940 {
  author = "Banks/Sam";
  description = "SUSASS WWII Allies Selector";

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
    magazines[] = {"LIB_MillsBomb:2", SMOKE_GRENADES};
    items[] = {TOOLS,GRUNT_MEDICAL};
    linkedItems[] = {LINKED};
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
      {{RIFLE},{RIFLE_MAG_RI}}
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
      "LIB_MillsBomb:8"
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
     weaponChoices[] = {
      {
        {RIFLE_CE},{RIFLE_CE_MAG}
      }
    };
    items[] += {};
    backpackItems[] += {CE_DETECTOR,CE_FORTIFYTOOL,SHOVEL};
    grenadeChoices[] = {{"2x Frag Grenades", "LIB_MillsBomb:2"},{"2x Molotov Cocktails", "NORTH_molotov:2"}};
  };

  class LAT : BASE {
    	magazines[] += {
      "LIB_No82:4"
    };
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
