#include "..\undef.hpp" // Reset defines

// put all rifle weapons
#define RIFLE "UK3CB_BAF_L85A3", "rhs_weap_mk17_STD", "rhs_weap_g36kv", "UK3CB_M16A3","UK3CB_FAMAS_F1","rhsusf_weap_MP7A2","uk3cb_auga2","UK3CB_ACR_Rifle","rhs_weap_m27iar","UK3CB_HK33KA2_RIS"
// put all mags for the weapons above -- only the compatible ones for the player's weapon will be given
#define RIFLE_MAG "rhs_mag_20Rnd_SCAR_762x51_m80_ball:8","rhs_mag_20Rnd_SCAR_762x51_m62_tracer:2","rhssaf_30rnd_556x45_EPR_G36:7","rhssaf_30rnd_556x45_Tracers_G36:4","rhs_mag_30Rnd_556x45_M855A1_Stanag:7","rhs_mag_30Rnd_556x45_M855A1_Stanag_Tracer_Red:4","UK3CB_FAMAS_25rnd_556x45:7","UK3CB_FAMAS_25rnd_556x45_Y:4","rhsusf_mag_40Rnd_46x30_FMJ:8","UK3CB_HK33_30rnd_556x45:7","UK3CB_HK33_30rnd_556x45_Y:4", "UK3CB_AUG_30Rnd_556x45_Magazine:7", "UK3CB_AUG_30Rnd_556x45_Magazine_R:4",
// give Riflemen extra mags
#define RIFLE_MAG_RI "rhs_mag_20Rnd_SCAR_762x51_m80_ball:8","rhs_mag_20Rnd_SCAR_762x51_m62_tracer:4","rhssaf_30rnd_556x45_EPR_G36:8","rhssaf_30rnd_556x45_Tracers_G36:4","rhs_mag_30Rnd_556x45_M855A1_Stanag:8","rhs_mag_30Rnd_556x45_M855A1_Stanag_Tracer_Red:4","UK3CB_FAMAS_25rnd_556x45:8","UK3CB_FAMAS_25rnd_556x45_Y:4","rhsusf_mag_40Rnd_46x30_FMJ:8","UK3CB_HK33_30rnd_556x45:8","UK3CB_HK33_30rnd_556x45_Y:4", "UK3CB_AUG_30Rnd_556x45_Magazine:7", "UK3CB_AUG_30Rnd_556x45_Magazine_R:4",

#define SIDEARM "rhsusf_weap_glock17g4"
#define SIDEARM_MAG "rhsusf_mag_17Rnd_9x19_JHP:2"

// put all GL weapons
#define RIFLE_GL "rhs_weap_g36kv_ag36", "UK3CB_M16A2_UGL","rhs_weap_m4a1_m320","UK3CB_FAMAS_F1_GLM203","rhs_weap_hk416d145_m320","rhs_weap_m16a4_carryhandle_M203","rhs_weap_m4a1_m320"
#define RIFLE_GL_MAG RIFLE_MAG

#define RIFLE_CE "rhs_weap_M590_5RD","rhs_weap_Izh18"
#define RIFLE_CE_MAG "rhsusf_5Rnd_Slug:10","rhsusf_5Rnd_00Buck:10","rhsgref_1Rnd_Slug:20","rhsgref_1Rnd_00Buck:20"

// UGL types - these should be classnames of items compatible with RIFLE_GL
// note: "type" here, if using a definition, MUST not have quotes around it. only the classname.
#define UGL_MAGS(_type,_count) _type##:##_count
#define UGL_FRAG 1Rnd_HE_Grenade_shell
#define UGL_SMOKEWHITE 1Rnd_Smoke_Grenade_shell
#define UGL_FLAREWHITE UGL_FlareWhite_F

// put all Carbine-style (shorter) weapons
#define CARBINE "rhs_weap_g36c", "rhs_weap_m4_carryhandle", "rhs_weap_hk416d10", "rhs_weap_m4a1_carryhandle"
#define CARBINE_MAG RIFLE_MAG "rhssaf_30rnd_556x45_EPR_G36:4","rhssaf_30rnd_556x45_Tracers_G36:2", "rhs_mag_30Rnd_556x45_M855A1_Stanag:7","rhs_mag_30Rnd_556x45_M855_Stanag_Tracer_Red:4"
#define CARBINE_MAG_RI RIFLE_MAG_RI
#define CARBINE_MAG_CREW "rhssaf_30rnd_556x45_EPR_G36:4","rhssaf_30rnd_556x45_Tracers_G36:2", "rhs_mag_30Rnd_556x45_M855A1_Stanag:4","rhs_mag_30Rnd_556x45_M855_Stanag_Tracer_Red:2"

#define SMG_RIFLE "rhsusf_weap_MP7A2", "UK3CB_MP5K_PDW"
#define SMG_MAG "rhsusf_mag_40Rnd_46x30_FMJ:8", "UK3CB_MP5_30Rnd_9x19_Magazine:8"
#define SMG_MAG_CREW "rhsusf_mag_40Rnd_46x30_FMJ:4", "UK3CB_MP5_30Rnd_9x19_Magazine:3"

#define AR_RIFLE "UK3CB_G3SG1_RIS", "UK3CB_BAF_L110A2"
#define AR_MAG "UK3CB_G3_50rnd_762x51:8", "UK3CB_BAF_556_100Rnd:8"
#define AR_MAG_ASST "UK3CB_G3_50rnd_762x51:12"

#define AT_LAUNCHER AT4(1)

#define MAT1_LAUNCHER CARLG(2,0)
#define MAT2_LAUNCHER CARLG(2,0)

#define DM_RIFLE "rhs_weap_hk416d145", "rhs_weap_SCARH_FDE_LB", "UK3CB_ACR_Rifle_Long"
#define DM_MAG "rhs_mag_30Rnd_556x45_M855A1_PMAG:11", "rhs_mag_20Rnd_SCAR_762x51_m80_ball:11", "rhs_mag_30Rnd_556x45_M855A1_Stanag_Pull:11"

#define MMG_RIFLE "UK3CB_MG3", "rhs_weap_fnmag", "UK3CB_BAF_L7A2"
#define MMG_MAG "UK3CB_MG3_100rnd_762x51_YM:8", "rhsusf_100Rnd_762x51_m80a1epr:8"
#define MMG_MAG_ASST "UK3CB_MG3_100rnd_762x51_YM:6", "rhsusf_100Rnd_762x51_m80a1epr:6"

#define SPOTTER_RIFLE "rhs_weap_m14ebrri", "rhsusf_weap_MP7A2"
#define SPOTTER_MAG "ACE_20Rnd_762x51_Mag_SD:11", "rhsusf_mag_40Rnd_46x30_FMJ:8"

#define SNP_RIFLE "rhs_weap_XM2010", "rhs_weap_XM2010_wd", "rhs_weap_XM2010_d", "rhs_weap_XM2010_sa", "rhs_weap_m24sws_d"
#define SNP_MAG "rhsusf_5Rnd_300winmag_xm2010:12", "rhsusf_5Rnd_762x51_m118_special_Mag:12", "rhsusf_5Rnd_300winmag_xm2010:12"

// [player getVariable "phxLoadout", (configProperties [_cfgPath, "true", true]) apply {configName _x}]

class RHS_GEAR_NATO_PMC_2020_MULTI {
  author = "Banks";
  description = "PMC: NATO Weapons";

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
      {{RIFLE},{RIFLE_MAG_RI}},
      {{CARBINE},{CARBINE_MAG_RI}}
      };
    
    magazines[] += {
      LEADER_SMOKES
    };
    items[] += {LEADER_TOOLS};
    linkedItems[] += {VECTOR};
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
          UGL_MAGS(UGL_FRAG,2),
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
          UGL_MAGS(UGL_FRAG,2),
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
      {{RIFLE_CE},{RIFLE_CE_MAG}}
    };
    magazines[] = {SMOKE_GRENADES};
    items[] += {CE_DEFUSE};
    backpackItems[] += {CE_DETECTOR,CE_FORTIFYTOOL,SHOVEL};
    //explosiveChoices[] = {{CE_SATCHEL},{CE_MINEAP},{CE_MINEAT},{CE_DEMOCHARGE}};
    grenadeChoices[] = {{CE_FRAG_GRENADES},{CE_INCEN_GRENADES}};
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
