using SimpleJSON;
using UnityEngine;

// This example is compiled separately from the game. Reuses existing art.
public sealed class OrchardPlugin : ICampaignPlugin
{
    public void Register(CampaignRegistry api)
    {
        api.Text["Morty/MortyOrchard/name"] = "Orchard Morty";
        api.Text["Morty/MortyOrchard/description"] = "A Morty who picked a good dimension.";
        api.Text["Morty/MortyOrchard/characteristic"] = "Green thumb";
        api.Definitions = delegate(string table, JSONNode rows)
        {
            if (table=="MortyInfo")
            {
                var m=api.Clone(rows,"MortyDefault","MortyOrchard");
                m["number"]="179";
                m["badgereq"]="0";
                m["elementtype"]="Paper";
                m["hpbase"]="62";
                m["stattotal"]="192";
            }
            if (table=="WorldInfo")
            {
                var w=api.Clone(rows,"Summer","Orchard");
                w["nodesetids"]="Autumn,Summer";
                w["materialid"]="Autumn";
                w["itemparttypesplit"]="0.75";
                api.Backgrounds["Orchard"]=Resources.Load<Sprite>("UI/Battle/BackgroundSprites/Autumn/Background");
            }
        };
    }
}
