#include <a_samp>

new Fome[MAX_PLAYERS];
new Sede[MAX_PLAYERS];

new previewObj[MAX_PLAYERS];
new bool:previewActive[MAX_PLAYERS];
new previewModel[MAX_PLAYERS];
new Float:previewRot[MAX_PLAYERS];

public OnGameModeInit()
{
    SetGameModeText("DayZ do PR");
    SetTimer("SistemaSobrevivencia",60000,true);
    print("Gamemode DayZ do PR iniciada.");
    return 1;
}

public OnPlayerConnect(playerid)
{
    Fome[playerid] = 100;
    Sede[playerid] = 100;
    previewActive[playerid] = false;

    SendClientMessage(playerid,-1,"Bem-vindo ao DayZ do PR.");
    SendClientMessage(playerid,-1,"Use /buildwall ou /buildgate para construir bases.");

    return 1;
}

public OnPlayerSpawn(playerid)
{
    new rand = random(3);

    if(rand == 0) SetPlayerPos(playerid,1480.0,-1700.0,13.5);
    if(rand == 1) SetPlayerPos(playerid,-2000.0,150.0,27.0);
    if(rand == 2) SetPlayerPos(playerid,1700.0,1450.0,10.0);

    GivePlayerWeapon(playerid,24,20);

    return 1;
}

forward SistemaSobrevivencia();
public SistemaSobrevivencia()
{
    for(new i=0;i<MAX_PLAYERS;i++)
    {
        if(IsPlayerConnected(i))
        {
            Fome[i] -= 2;
            Sede[i] -= 3;

            if(Fome[i] <= 0 || Sede[i] <= 0)
            {
                SetPlayerHealth(i,0);
            }
        }
    }
}

StartPreview(playerid, model)
{
    new Float:x,Float:y,Float:z,Float:a;

    GetPlayerPos(playerid,x,y,z);
    GetPlayerFacingAngle(playerid,a);

    previewObj[playerid] = CreatePlayerObject(playerid,model,x+2,y,z,0,0,a);

    previewModel[playerid] = model;
    previewRot[playerid] = a;
    previewActive[playerid] = true;

    SendClientMessage(playerid,-1,"Modo construcao: /confirmar /rotacionar /cancelar");
}

ConfirmBuild(playerid)
{
    new Float:x,Float:y,Float:z;

    GetPlayerPos(playerid,x,y,z);

    CreateObject(previewModel[playerid],x+2,y,z,0,0,previewRot[playerid]);

    DestroyPlayerObject(playerid,previewObj[playerid]);
    previewActive[playerid] = false;

    SendClientMessage(playerid,-1,"Construcao finalizada.");
}

RotateBuild(playerid)
{
    previewRot[playerid] += 90.0;
    SetPlayerObjectRot(playerid,previewObj[playerid],0,0,previewRot[playerid]);
}

CancelBuild(playerid)
{
    DestroyPlayerObject(playerid,previewObj[playerid]);
    previewActive[playerid] = false;
    SendClientMessage(playerid,-1,"Construcao cancelada.");
}

public OnPlayerCommandText(playerid, cmdtext[])
{

    if(strcmp(cmdtext,"/buildwall",true)==0)
    {
        StartPreview(playerid,980);
        return 1;
    }

    if(strcmp(cmdtext,"/buildgate",true)==0)
    {
        StartPreview(playerid,971);
        return 1;
    }

    if(strcmp(cmdtext,"/confirmar",true)==0)
    {
        if(previewActive[playerid]) ConfirmBuild(playerid);
        return 1;
    }

    if(strcmp(cmdtext,"/rotacionar",true)==0)
    {
        if(previewActive[playerid]) RotateBuild(playerid);
        return 1;
    }

    if(strcmp(cmdtext,"/cancelar",true)==0)
    {
        if(previewActive[playerid]) CancelBuild(playerid);
        return 1;
    }

    if(strcmp(cmdtext,"/comer",true)==0)
    {
        Fome[playerid] = 100;
        SendClientMessage(playerid,-1,"Voce comeu comida.");
        return 1;
    }

    if(strcmp(cmdtext,"/beber",true)==0)
    {
        Sede[playerid] = 100;
        SendClientMessage(playerid,-1,"Voce bebeu agua.");
        return 1;
    }

    return 0;
}
