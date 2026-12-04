// Original SynapseOS equipment. Textures and geometry are generated in this repository.
class ATLAS_TOCMonitor: House_F {
    scope=2;scopeCurator=2;displayName="SynapseOS / Desk Monitor";author="Axion Interactive";
    editorCategory="ATLAS_Equipment";editorSubcategory="ATLAS_TOCEquipment";
    model="\x\sics\addons\core\models\atlas_monitor.p3d";
    hiddenSelections[]={"screen"};hiddenSelectionsTextures[]={"#(rgb,8,8,3)color(0.008,0.022,0.03,1)"};
    simulation="house";destrType="DestructNo";armor=120;mapSize=0.8;cost=0;
};
class ATLAS_TOCTripod: ATLAS_TOCMonitor {displayName="SynapseOS / Tripod Display";model="\x\sics\addons\core\models\atlas_tripod.p3d";mapSize=1.5;};
class ATLAS_ProjectionScreen: ATLAS_TOCMonitor {displayName="SynapseOS / Projection Screen";model="\x\sics\addons\core\models\atlas_projection_screen.p3d";mapSize=2.5;};
class ATLAS_TOCWorkstation: ATLAS_TOCMonitor {editorSubcategory="ATLAS_TOCComputers";displayName="SynapseOS / Command Workstation";model="\x\sics\addons\core\models\atlas_workstation.p3d";mapSize=1.2;};
class ATLAS_Projector: ATLAS_TOCMonitor {displayName="SynapseOS / Projector";model="\x\sics\addons\core\models\atlas_projector.p3d";hiddenSelections[]={};hiddenSelectionsTextures[]={};mapSize=0.5;};
class ATLAS_IPCamera: ATLAS_TOCMonitor {editorSubcategory="ATLAS_Cameras";displayName="SynapseOS / IP Camera";model="\x\sics\addons\core\models\atlas_ip_camera.p3d";hiddenSelections[]={};hiddenSelectionsTextures[]={};mapSize=0.25;};
