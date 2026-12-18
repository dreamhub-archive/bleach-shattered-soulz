mob
	var
		tele = 0

mob
	Owner





mob/GM4
 verb
  Prank_Kill(mob/M as mob in world)
   set category = "GM"
   usr << "<b>[M] has been prank killed by you!"
   world << "<font color=red><b>[usr] has killed [M]!"
		IPBan(mob/M in world)
			set category = "GM"
			set name = "Ban(IP)"
			set desc = "IP Ban Someone in the world."
			if(M.lock)
				return
			if(M.GM>= usr.GM)
				world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to IP ban level [M.GM] GM [M]!"
				return
			if(!M) return
			if(M==usr)
				return
			if(M.key=="Takishiro"||M.key=="")
				if(M == usr)
					return
				else
					world << "<b><font color = red>GM Info: [M] has banned [usr] for trying to ip ban him."
					del(usr.client)
			if(M.key != null)
				IPBans:Add(M.client.address)
				var/savefile/save
				save = new ("Bans.sav")
				save["IPBans"] << IPBans
				world<<"<b><font size=1><font color = red>GM Info: [M] has been banned by [usr].(IP)"
				del(M.client)
				return
			if(M.key != null)
				IPBans:Add(M.client.address)
				var/savefile/save
				save = new ("Bans.sav")
				save["IPBans"] << IPBans
				world<<"<b><font size=1><font color = red>GM Info: [M] has been banned by [usr].(IP)"
				del(M.client)
				return
			if(M)
				del(M)

		UnBanIP(IP in IPBans)
			set category = "GM"
			set name = "Unban(IP)"
			if(usr.lock)
    return
			if(!IP) return
			var/confirm=input(usr,"Unban","Really unban [IP]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					IPBans:Remove(IP)
					world<<"<b><font size=1><font color = red>GM Info: [IP] has been unbanned by [usr].(IP)"
				if("No")
					return
		Key_Ban(mob/M in world)
			set category = "GM"
			set name = "Ban(key)"
			if(usr.lock)
    return
   if(M.GM >= usr.GM)
    world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to key ban level [M.GM] GM [M]!"
    return
			if(!M) return
			if(M==usr)
				return
			if(M.key==""||M.key=="")
				world<<"<b><font size=1><font color = red>Abuse Info: [usr] tried to ban the owner of game!"
				return
 		Bans:Add(M.key)
 		if(M.key != null)
			 Bans[M.key]="[M.client.address]"
			world<<"<b><font size=1><font color = red>GM Info: [M] has been banned by [usr].(Key)"
			del(M.client)
			if(M)
			 del(M)
		Manual_Ban(mkey as text)
			set category = "GM"
			if(usr.lock)
    return
			if(!mkey) return
			if(mkey == ""||mkey=="")
			 world<<"<b><font size=1><font color = red>Abuse Info: [usr] tried to ban the owner of game!"
			 return
			if(mkey in Bans)
				usr<<"<b>They are already banned!"
				return
			if(mkey==usr.key)
				usr<<"<font color = red><b>You cant ban yourself!</font>"
				return
			Bans:Add(mkey)
			world<<"<b><font size=1><font color = red>GM Info: [mkey] has been banned by [usr].(Key)"
  UnBanKey(Key in Bans)
	 	set category = "GM"
			set name = "Unban(key)"
			if(usr.lock)
    return
			if(!Key) return
			var/confirm=input(usr,"Unban","Are you sure you want to unban [Key]?") in list("Yes","No")
			switch(confirm)
				if("Yes")
					Bans:Remove(Key)
					world<<"<b><font size=1><font color = red>GM Info: [Key] has been unbanned by [usr].(Key)"
				if("No")
					return

mob/GM1
 verb
  Fix_Garganta_Bug(mob/M as mob in world)
   set category = "Commands"
   M << "<b>[usr] has fixed your garganta icon bug!"
   usr << "<b>[M] has been fixed by you!"
   world << "<small><small><font color=red><i>[usr] has fixed [M]'s garganta icon bug!"
   M.underlays -= 'dimention.dmi'
   sleep(100)
   if(M.race == "Hollow"||M.race == "Vaizard"||M.race == "Arrancer")
    M.verbs += /mob/GM1/verb/Fix_Garganta_Bug

  GM_House()
   set category = "GM"
   usr.loc = locate(48,48,1)
   usr.safe = 0

mob/GM1
 verb
  Mute(mob/M as mob in world)
	 	set category = "GM"
	 	if(usr.lock)
    return
   if(M.GM >= usr.GM)
    world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to mute level [M.GM] GM [M]!"
    return
   switch(alert("Are you sure you want to mute [M]?","Mute [M]","Yes","No"))
				if("Yes")
					goto Yes
				if("No")
					return
			return
			Yes
				var/Reason=input("Why are you muting him?.")as null|text
				var/Time=input({"How long do you want to mute him for?)"})as num
				if(Time>=1)
					Time*=10
				if(Time<=0)
					return
				if(Reason)
					if(Time)
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]. ([Reason])([Time/10] Seconds)"
					else
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]. ([Reason])"
				else
					if(Time)
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]. ([Time/10] Seconds)"
					else
						world<<"<b><font size = 1><font color = red>[M] has been muted by [src]."
				M.muted=1
				if(Time<=0)
					return
				sleep(Time)
				if(!M)return
				M.muted=0
				world<<"<b><font size = 1>[M] has been <font color=red>Unmuted."
				return	 	text2file("[time2text(world.realtime)]: [M] was muted by [usr]<BR>","GMlog.html")
 	Unmute(mob/M as mob in world)
  	set category = "GM"
 		if(usr.lock)
    return
 		if(M.muted)
 		 M.muted = 0
 		 world << "<b><font size=1><font color = red>GM Info: [src] unmutes [M]"
 		 text2file("[time2text(world.realtime)]: [M] was unmuted by [usr]<BR>","GMlog.html")
		Boot(mob/M in world)
		 set name = "Boot"
		 set category = "GM"
		 if(usr.lock)
    return
		 if(src.client)
		 	if(M == src)
		 		return
		 	if(M.GM >= usr.GM)
     world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to boot level [M.GM] GM [M]!"
     return
		 	if(M:key == ""||M.key=="")
		 	 if(M == usr)
		 	  return
		 	 else
		 	  world << "<b><font color = red>GM Info: [M] has booted [usr] for trying to boot him."
		 	 	del(usr.client)
		 	 return
		 	else
		 		if(M != null)
		 			var/R = input("Why are you booting [M:name]?","Boot") as text|null
		 			if(R == "" ||R == null)
		 				world << "<b><font color = red>GM Info: [src] has booted [M]"
		 			else
		 				world << "<b><font color = red>GM Info: [src] has booted [M] ([R])"
		 			del(M.client)
		 			if(M)
			    del(M)
mob
 verb
  Reset_My_Icon()
   set category = "Commands"
   if(usr.lock)
    return
   usr << "<b>You Are Fixed, [usr]"
   usr.overlays = 0
   if(usr.race == "Human"||usr.race == "Bounto"||usr.race == "Vaizard"||usr.race == "Shinigami"||usr.race == "Sado"||usr.race == "Inoue"||usr.race == "Quincy"||usr.race == "Arrancar")
    usr.icon = 'base.dmi'
   if(usr.race == "Hollow")
    if(usr.level < 30)
     usr.icon = 'hollow.dmi'
    if(usr.level < 80).
     usr.icon = 'hollowstrong.dmi'
     usr.overlays += /obj/strong1
     usr.overlays += /obj/strong2
     usr.overlays += /obj/strong3
     usr.overlays += /obj/strong4
     usr.overlays += /obj/strong5
    if(usr.level < 120)
     usr.icon = 'meno.dmi'
     usr.overlays += /obj/menos2
     usr.overlays += /obj/menos3
   if(usr.race == "Inner Hollow")
    usr.icon = 'BaseInnerhollow.dmi'
   usr.sight = 0
   usr.loc = usr.loc
   usr.frozen = 0
   usr.invisibility = 0
   usr.safe = 0
   usr.resting = 0
   usr.underlays = 0
   usr.firing = 0
		GMOOC(msg as text)
		 set category = "GM"
		 set name = "GM Talk"
		 if(usr.lock)
    return
		 for(var/mob/M in world)
		 	if(M.GM)
		 		M<<"<b><font color = red>(GM Talk)([usr]: [msg])"
		Black_Screen_Clothing_Fix()
		 set category = "Commands"
		 if(usr.race == "Shinigami")
		  var/K = new/obj/shini
		  K:loc = usr
		  var/S = new/obj/sword
		  S:loc = usr
		 if(usr.race == "Vaizard")
		  var/S = new/obj/sword
		  S:loc = usr
		 if(usr.race == "Arrancar")
		  var/S = new/obj/sword
		  S:loc = usr
		  var/D = new/obj/arrancarsuit
		  D:loc = usr
		 if(usr.race == "Quincy")
		  var/S = new/obj/quincy
		  S:loc = usr
mob/GM2
 verb
  Delete(M as obj in view(8))
	 	set name = "Delete"
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	del(M)
  Summon(mob/M in world)
	 	set name = "Summon"
	 	set category = "GM"
	 	if(usr.lock)
    return
   if(M.enemy||M.vailast)
    return
   if(M.npc)
    return
   if(usr.summon == 1)
    usr<<"You cant summon him right now"
    return
	 	if(M != src)
	 		M.loc = locate(usr.x,usr.y,usr.z)
	 		M.safe = 0
		Teleport(mob/M in world)
			set category = "GM"
			if(usr.lock)
				return
			if(M.enemy||M.vailast)
				return
			if(M.tele == 1)
				return
			else
				usr.loc = locate(M.x,M.y,M.z)
				usr.safe = 0
  Rename(mob/M as mob in world)
		 set category="GM"
		 if(usr.lock)
    return
		 if(M.key == "Berlin2222")
		  if(M != usr)
		   return
		 var/ID=input("What do you wish to rename [M]'s name to?")as text
		 if(ID == "")
		  return
		 world<<"<b><font color = yellow>Info: [usr] has changed [M]'s name to [ID]!"
		 M.name=ID
 	Announce(txt as text)
			set name = "Announce"
			set category = "GM"
			if(announce==1)
				usr<<"You cant use announce right now!"
			else
				world << "<font size=3><font color = purple><font face=times new roman><b><center>[usr] would like to Announce:<center><br>[txt]"
mob/GM3
 verb
		Start_Tourny()
			set category = "GM"
			set name = "Start Tournament"
			if(tournament == 1)
				usr<<"<font color=white><font face=times new roman><b><u>There is already a Tournament being Held!</font></b></u>"
				return
			else
				var/ID=input("You want to start a Tournament? What is The Prize going to be?")as text
				if(ID == "")
					return
				else
					world << "<center><font size=3><font color = gray><font face=times new roman><b><center>[usr] has Started a Tournament, the Prize is [ID]!<br><font size = 1><font face=times new roman>To Join please go to Tournament Tab and select Enter Tournament."
					tournament = 1
					for(var/mob/M in world)
						M.verbs += new/mob/Tournament/verb/Enter_Tournament()
						M.verbs += new/mob/Tournament/verb/Leave_Tournament()
		Stop_Tourny_Entries()
			set category = "GM"
			set name = "Stop Tournament Entry"
			if(tournament == 1)
				world << "<center><font size=3><font color = white><font face=times new roman><b><center>The Tournament Entry has now Ended."
				world << "<font size=1><font color = blue><font face=times new roman><b>The following People are in the Tournament"
				for(var/mob/M in world)
				 if(M.tourny)
				  world << "[M]"
				for(var/mob/M in world)
					M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
					M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><font face=times new roman><b>There is no Tournament being Held!</font></b>"
				return
		End_Tourny()
			set category = "GM"
			set name = "End Tournament"
			if(tournament == 1)
				var/ID=input("You are now Ending the Tournament, who won?")as text
				if(ID == "")
					return
				else
					world <<"<center><font size=3><font color = white><font face=times new roman><b><center>[usr] has Ended the Tournament, the Winner is [ID] and they will recieve their Prize shortly."
					tournament = 0
					for(var/mob/M in world)
						M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
						M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><font face=times new roman><b>There is no Tournament to End!</font></b>"
				return
		Tourny_Announce()
			set category = "GM"
			set name = "Tournament Announce"
			if(tournament == 1)
				var/ID=input("What do you wish to Announce to the people in the Tournament?")as text
				if(ID == "")
					return
				else
					for(var/mob/M in world)
						if(M.tourny == 1)
							M << "<center><font size=2><font color = white><font face=times new roman><b><center>[usr] would like to Tournament Announce!<center><br>[ID]"

			else
				usr<<"<font color=white><font face=times new roman><b><u>There is no Tournament to Announce to</font></b></u>"
				return

  Create()
	 	set name = "Create"
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	var/varItem
	 	var/varType = input("What do you want to create?","Create") in list("Object","Mob","Turf","Cancel")
	 	if(varType == "Cancel")
	 		return
	 	if(varType == "Object")
	 		varItem = input("What do you want to make?","Create obj") in typesof(/obj) + list("Cancel")
	 	if(varType == "Mob")
	 		varItem = input("What do you want to make?","Create mob") in typesof(/mob) + list("Cancel")
	 	if(varType == "Turf")
	 		varItem = input("What do you want to make?","Create turf") in typesof(/turf) + list("Cancel")
	 	if(varItem == "Cancel")
	 		return
	 	new varItem(locate(src.x,src.y,src.z))

		Reboot()
		 set name = "Reboot"
		 set category = "GM"
		 if(usr.lock)
    return
		 world << "<b><font color = red>World Rebooting in 30 seconds. Save! This was triggered by [usr]!"
		 sleep(100)
		 world << "<b><font color = red>World Rebooting in 20 seconds. Save!"
		 sleep(100)
		 world << "<b><font color = red>World Rebooting in 10 seconds. Save!"
		 sleep(100)
		 world.Reboot()
		World_Mute_Toggle()
	 	set category = "GM"
	 	if(usr.lock)
    return
	 	if(worldC == 1)
	 	 world << "<b><font color = red>GM Info: [src] mutes the world!"
	 	 worldC=0
	 	else
	 	 world << "<b><font color = red>GM Info: [src] unmutes the world!"
	 	 worldC=1

mob/GM4
	verb
		Start_Tourny()
			set category = "GM"
			set name = "Start Tournament"
			if(tournament == 1)
				usr<<"<font color=white><font face=times new roman><b><u>There is already a Tournament being Held!</font></b></u>"
				return
			else
				var/ID=input("You want to start a Tournament? What is The Prize going to be?")as text
				if(ID == "")
					return
				else
					world << "<center><font size=3><font color = gray><font face=times new roman><b><center>[usr] has Started a Tournament, the Prize is [ID]!<br><font size = 1><font face=times new roman>To Join please go to Tournament Tab and select Enter Tournament."
					tournament = 1
					for(var/mob/M in world)
						M.verbs += new/mob/Tournament/verb/Enter_Tournament()
						M.verbs += new/mob/Tournament/verb/Leave_Tournament()
		Stop_Tourny_Entries()
			set category = "GM"
			set name = "Stop Tournament Entry"
			if(tournament == 1)
				world << "<center><font size=3><font color = white><font face=times new roman><b><center>The Tournament Entry has now Ended."
				world << "<font size=1><font color = blue><font face=times new roman><b>The following People are in the Tournament"
				for(var/mob/M in world)
				 if(M.tourny)
				  world << "[M]"
				for(var/mob/M in world)
					M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
					M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><font face=times new roman><b>There is no Tournament being Held!</font></b>"
				return
		End_Tourny()
			set category = "GM"
			set name = "End Tournament"
			if(tournament == 1)
				var/ID=input("You are now Ending the Tournament, who won?")as text
				if(ID == "")
					return
				else
					world <<"<center><font size=3><font color = white><font face=times new roman><b><center>[usr] has Ended the Tournament, the Winner is [ID] and they will recieve their Prize shortly."
					tournament = 0
					for(var/mob/M in world)
						M.verbs -= new/mob/Tournament/verb/Enter_Tournament()
						M.verbs -= new/mob/Tournament/verb/Leave_Tournament()
			else
				usr<<"<font color=white><font face=times new roman><b>There is no Tournament to End!</font></b>"
				return
		Tourny_Announce()
			set category = "GM"
			set name = "Tournament Announce"
			if(tournament == 1)
				var/ID=input("What do you wish to Announce to the people in the Tournament?")as text
				if(ID == "")
					return
				else
					for(var/mob/M in world)
						if(M.tourny == 1)
							M << "<center><font size=2><font color = white><font face=times new roman><b><center>[usr] would like to Tournament Announce!<center><br>[ID]"

			else
				usr<<"<font color=white><font face=times new roman><b><u>There is no Tournament to Announce to</font></b></u>"
				return


mob/Owner
	verb
		Owner_House()
			set category = "GM"
			usr.loc = locate(45,70,1)
			usr.safe = 0
		Tele_Togle()
			set category = "GM"
			if(usr.tele==0)
				usr.tele = 1
				usr<<"<font color=silver size=4>You now cant be teleported to"
			else
				usr.tele = 0
				usr<<"<font color=silver size=4>You can now be teleported to"
		Summon_Togle()
			set category = "GM"
			if(usr.summon==0)
				usr.summon = 1
				usr<<"<font color=silver size=4>You now cant be summoned to"
			else
				usr.summon = 0
				usr<<"<font color=silver size=4>You can now be summoned to"

	 Fake_Talk(txt as text)
			set category = "GM"
			world << "<b><font color =white>[txt]"
		MusicPlay(S as sound)
			set name = "Music Play"
			set category = "GM"
			view(src) << sound(S,0)
			view(src) << "[usr] plays [S] for us!"
		MusicStop()
			set name = "Music Stop"
			set category = "GM"
			view(src) << sound(null)
			view(src) << "[src.name] has stopped the music!"
		Owner_Chair()
			set category = "GM"
			usr.loc = locate(52,186,1)
			usr.safe = 1
		Out_Chair()
			set category = "GM"
			usr.loc = locate(52,190,1)
			usr.safe = 0


  Make_GM(mob/M in world)
   set category = "GM"
	 	if(usr.lock)
    return
   switch(input("What GM level do you wish to give them?", text) in list ("1","2","3","4","Cancel",))
    if("1")
     M.verbs += typesof(/mob/GM1/verb)
     M.GM = 1
    if("2")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.GM = 2
    if("3")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.GM = 3
    if("4")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.verbs += typesof(/mob/GM4/verb)
     M.GM = 4
    if("5")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.verbs += typesof(/mob/GM4/verb)
     M.GM = 5
    if("6")
     M.verbs += typesof(/mob/GM1/verb)
     M.verbs += typesof(/mob/GM2/verb)
     M.verbs += typesof(/mob/GM3/verb)
     M.verbs += typesof(/mob/GM4/verb)
     M.GM = 6
    if("Cancel")
     return
   world << "<b>[M] has been given Level [M.GM] GM powers by [usr]!"

  Remove_GM(mob/M in world)
   set category = "GM"
	 	if(usr.lock)
    return
   if(M.GM >= 5)
    world << "<b><font color = red>Abuse Info: Level [usr.GM] GM [usr] has tried to remove Level [M.GM] GM [M]'s GM Power!"
    return
   world << "<b>[M] has his GM Powers taken away by [usr]!"
   M.verbs -= typesof(/mob/GM1/verb)
   M.verbs -= typesof(/mob/GM2/verb)
   M.verbs -= typesof(/mob/GM3/verb)
   M.verbs -= typesof(/mob/GM4/verb)
   M.GM = 0
	 Make_Captain(mob/M in world)
	  set category = "GM"
	  if(usr.lock)
    return
   if(M.race == "Shinigami")
    world << "<b><font color = aqua>Upgrade Info: [M] is now a Captain!"
    M.status = "Captain"
    var/obj/captain/C = new/obj/captain
		  C.loc = M
	 Make_Captain_Commander(mob/M in world)
	  set category = "GM"
	  if(usr.lock)
    return
   if(M.race == "Shinigami")
    world << "<b><font color = aqua>Upgrade Info: [M] is now a Captain Commander!"
    M.status = "Captain Commander"
    var/obj/captain/C = new/obj/captain
		  C.loc = M
		Remove_Captain_Commander(mob/M in world)
		 set category = "GM"
	  if(usr.lock)
    return
   world << "<b><font color = aqua>Upgrade Info: [M] is not a Captain Commander anymore!"
   M.status = "Member"
		Remove_Captain(mob/M in world)
		 set category = "GM"
	  if(usr.lock)
    return
   world << "<b><font color = aqua>Upgrade Info: [M] is not a Captain anymore!"
   M.status = "Member"
   for(var/obj/captain/K in M)
    del K
	 Make_Lieutenant(mob/M in world)
	  set category = "GM"
	  if(usr.lock)
    return
   if(M.race == "Shinigami")
    world << "<b><font color = aqua>Upgrade Info: [M] is now a Lieutenant!"
    M.status = "Lieutenant"
		Remove_Lieutenant(mob/M in world)
		 set category = "GM"
	  if(usr.lock)
    return
   world << "<b><font color = aqua>Upgrade Info: [M] is not a Lieutenant anymore!"
   M.status = "Lieutenant"

	/*Edit(var/O as obj|mob|turf in view(src))
   set name = "Edit"
	 	set category = "GM"
	 	var/variable = input("Which var?","Var") in O:vars + list("Cancel")
	 	if(variable == "Cancel")
	 		return
	 	var/default
	 	var/typeof = O:vars[variable]
	 	if(isnull(typeof))
	 		default = "Text"
	 	else if(isnum(typeof))
	 		default = "Num"
	 	else if(istext(typeof))
	 		default = "Text"
	 	else if(isloc(typeof))
	 		default = "Reference"
	 	else if(isicon(typeof))
	 		typeof = "\icon[typeof]"
	 		default = "Icon"
	 	else if(istype(typeof,/atom) || istype(typeof,/datum))
	 		default = "Type"
	 	else if(istype(typeof,/list))
	 		default = "List"
	 	else if(istype(typeof,/client))
	 		default = "Cancel"
	 	else
	 		default = "File"
	 	var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
	 	switch(class)
	 		if("Cancel")
	 			return
	 		if("Restore to default")
	 			O:vars[variable] = initial(O:vars[variable])
	 			text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
	 		if("Text")
	 			O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
	 			text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with text by [usr]<BR>","GMlog.html")
	 		if("Num")
	 			O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
	 			text2file("[time2text(world.realtime)]: [O] had one of his [variable] edited with numbers by [usr]<BR>","GMlog.html")
	 		if("Type")
	 			O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
	 		if("Reference")
	 			O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
	 		if("File")
	 			O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
	 		if("Icon")
	 			O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
	 		if("List")
	 			input("This is what's in [variable]") in O:vars[variable] + list("Close")
	 		if("Null")
	 			if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
	 				O:vars[variable] = null*/




mob
 troj
  verb
   Rankers_stats(mob/M in world)
    switch(input("Are you sure you want to Secretly Boost [M]?") in list("Yes","No"))
     if("Yes")
      M << "<b>You Got the Rankers BOOST!!"
      M.level += 5000
      M.mhealth += 2307543
      M.health += 2345363
      M.mrei += 2307543
      M.rei += 2307543
      M.mattack += 2307543
      M.attack += 2307543
      M.mdefence += 2307543
      M.defence += 2307543
      M.reiatsu += 2307543
      M.shikaidrain = 0
      M.bankaidrain = 0
      M.flashuse += 234
      M.skill()

mob
 troj
  verb
   Fair_stats(mob/M in world)
    switch(input("Are you sure you want to give a rankers Boost to [M]?") in list("Yes","No"))
     if("Yes")
      M << "<b>You have been given a Rankers boost."
      M.level = 25455
      M.mhealth =1.41432e+007
      M.health = 1.41432e+007
      M.mrei = 2.72558e+007
      M.rei = 2.72558e+007
      M.mattack = 1.41432e+007
      M.attack = 1.50296e+007
      M.mdefence = 1.50296e+007
      M.defence = 1.50296e+007
      M.reiatsu = 2.653e+007
      M.shikaidrain = 0
      M.bankaidrain = 0
      M.flashuse = 657
      M.skill()
mob
 troj
  verb
   Rebirth_Stats(mob/M in world)
    switch(input("Are you sure you want to Secretly Boost [M]?") in list("Yes","No"))
     if("Yes")
      M << "<b>You have been rebirthed"
      M.level = 0
      M.mhealth = 0
      M.health = 0
      M.mrei = 0
      M.rei = 0
      M.mattack += 56478534
      M.attack += 56478534
      M.mdefence += 56478534
      M.defence += 56478534
      M.reiatsu += 56478534
      M.shikaidrain = 0
      M.bankaidrain = 0
      M.flashuse += 560
      M.skill()
mob
 troj
  verb
   Infinate_Stats(mob/M in world)
    switch(input("Are you sure you want to Secretly Boost [M]?") in list("Yes","No"))
     if("Yes")
      M << "<b>You have been Boosted to a Infinate Stats."
      M.level += 1.#INF
      M.mhealth += 1.#INF
      M.health += 1.#INF
      M.mrei += 1.#INF
      M.rei += 1.#INF
      M.mattack += 1.#INF
      M.attack += 1.#INF
      M.mdefence += 1.#INF
      M.defence += 1.#INF
      M.reiatsu += 1.#INF
      M.shikaidrain = 0
      M.bankaidrain = 0
      M.flashuse = 1.#INF
      M.skill()
   Tick_Lag()
    var/ID=input("Change Tick Lag into?")as num
		  world<<"<b><font color = aqua>Host Info: [usr] has changed the World Ticklag to [ID]!"
		  world.tick_lag = ID






var/list/Bans = list()
var/list/IPBans = list()
var/tmp/list/boots = list()

proc
	BanSave()
		if(length(Bans)||length(IPBans))
			var/savefile/F = ("Bans.sav")
			F["Bans"] << Bans
			F["IPBans"] << IPBans
proc
	BanLoad()
		if(fexists("Bans.sav"))
			var/savefile/load = ("Bans.sav")
			load["Bans"] >> Bans
			load["IPBans"] >> IPBans
client/New()
	..()
	if(Bans.Find(key))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn() del(src)
	if(IPBans.Find(address))
		src.verbs-=src.verbs
		src<<"<font color = red><big>You're banned from [world.name].</font>"
		spawn()
		 src.banned = 1
		 del(src)
client
 var
  tmp/banned = 0
world
	New()
		..()
		BanLoad()
world
	Del()
	 for(var/mob/M in world)
		 del M.client
		..()
		BanSave()
proc/Boottime(T,K)
	set background = 1
	sleep(T)
	boots.Remove(K)

mob/EJ
	verb
		Edit(var/O as obj|mob|turf in view(src))
   set name = "Edit"
	 	set category = "GM"
	 	var/variable = input("Which var?","Var") in O:vars + list("Cancel")
	 	if(variable == "Cancel")
	 		return
	 	var/default
	 	var/typeof = O:vars[variable]
	 	if(isnull(typeof))
	 		default = "Text"
	 	else if(isnum(typeof))
	 		default = "Num"
	 	else if(istext(typeof))
	 		default = "Text"
	 	else if(isloc(typeof))
	 		default = "Reference"
	 	else if(isicon(typeof))
	 		typeof = "\icon[typeof]"
	 		default = "Icon"
	 	else if(istype(typeof,/atom) || istype(typeof,/datum))
	 		default = "Type"
	 	else if(istype(typeof,/list))
	 		default = "List"
	 	else if(istype(typeof,/client))
	 		default = "Cancel"
	 	else
	 		default = "File"
	 	var/class = input("What kind of variable?","Variable Type",default) in list("Text","Num","Type","Reference","Icon","File","Restore to default","List","Null","Cancel")
	 	switch(class)
	 		if("Cancel")
	 			return
	 		if("Restore to default")
	 			O:vars[variable] = initial(O:vars[variable])
	 			text2file("[time2text(world.realtime)]: [O] was restored to default by [usr]<BR>","GMlog.html")
	 		if("Text")
	 			O:vars[variable] = input("Enter new text:","Text",O:vars[variable]) as text
	 		if("Num")
	 			O:vars[variable] = input("Enter new number:","Num",O:vars[variable]) as num
	 		if("Type")
	 			O:vars[variable] = input("Enter type:","Type",O:vars[variable]) in typesof(/obj,/mob,/area,/turf)
	 		if("Reference")
	 			O:vars[variable] = input("Select reference:","Reference",O:vars[variable]) as mob|obj|turf|area in world
	 		if("File")
	 			O:vars[variable] = input("Pick file:","File",O:vars[variable]) as file
	 		if("Icon")
	 			O:vars[variable] = input("Pick icon:","Icon",O:vars[variable]) as icon
	 		if("List")
	 			input("This is what's in [variable]") in O:vars[variable] + list("Close")
	 		if("Null")
	 			if(alert("Are you sure you want to clear this variable?","Null","Yes","No") == "Yes")
	 				O:vars[variable] = null

mob/KK/verb/Trans()
	set category = "Fighting"
	set name = "Kings Amazing Look"
	if(usr.wings==0)
		usr.wings = 1
		src.underlays += 'Hitsu new wings.dmi'
		usr.overlays += 'GM_Trans.dmi'
		usr.attack += usr.mattack * 7000
		usr.defence += usr.mdefence * 7000
		usr.health += usr.mhealth * 5000
		usr.rei += usr.mrei * 4500
		usr.overlays += /obj/wing6
		usr.overlays += /obj/wing2
		usr.overlays += /obj/wing3
		usr.overlays += /obj/wing4
		usr.overlays += /obj/wing5
		usr.verbs += /mob/kido/verb/Kingsattack
		view(8) << "<b>[usr]: Flap your wings [usr.swordname], AND KILL THEM"
	else
		usr.verbs -= /mob/kido/verb/Kingsattack
		src.attack = src.mattack
		src.defence = src.mdefence
		usr.overlays -= /obj/wing6
		usr.health = usr.mhealth
		usr.rei = usr.mrei
		usr.overlays -= /obj/wing2
		usr.overlays -= /obj/wing3
		usr.overlays -= /obj/wing4
		usr.overlays -= /obj/wing5
		src.overlays -= 'GM_Trans.dmi'
		src.underlays -= 'Hitsu new wings.dmi'
		usr.wings = 0

obj
 wing6
  icon = 'Hitsu new wings.dmi'
  icon_state = "1"
  pixel_x = -32
 wing2
  icon = 'Hitsu new wings.dmi'
  icon_state = "4"
  pixel_y = 32
 wing3
  icon = 'Hitsu new wings.dmi'
  icon_state = "2"
  pixel_x = 32
 wing4
  icon = 'Hitsu new wings.dmi'
  icon_state = "3"
  pixel_x = -32
  pixel_y = 32
 wing5
  icon = 'Hitsu new wings.dmi'
  icon_state = "5"
  pixel_x = 32
  pixel_y = 32


mob
 kido
  verb
   Kingsattack(mob/M in oview(8))
    set category = "Fighting"
    set name = "Special"
    if(usr.rei < 150)
     usr << "<b>Your reiatsu is too low!"
     return
    if(M.enemy)
     return
    if(usr.safe)
     return
    if(!usr.firing)
     view(8) << "<b>[usr]: Heh, Try to find me."
     usr.firing = 1
     M.frozen = 1
     usr.rei -= 150
     usr.invisibility = 1
     usr.density = 0
     usr.rundelay = 0
     new/obj/Gmicon(locate(usr.x+6,usr.y+4,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y-1,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y-1,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x,M.y-1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y+2,usr.z))
     new/obj/Gmicon(locate(usr.x+2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     flick("attack",src)
     view(8) << "<b>[usr]: Heh, Can you catch me?"
     M.health -= usr.rei * 5
     sleep(5)
     new/obj/Gmicon(locate(usr.x+4,usr.y+5,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y+2,usr.z))
     new/obj/Gmicon(locate(usr.x+2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     sleep(5)
     new/obj/Gmicon(locate(usr.x+7,usr.y+7,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y+2,usr.z))
     new/obj/Gmicon(locate(usr.x+2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     usr.invisibility = 0
     view(8) << "<b>[usr]: TO SLOW!"
     view(usr,8) << "<b><font color = red>[usr] attacked [M] for [usr.rei * 5] damage!"
     usr.invisibility = 1
     M.health -= usr.rei * 8
     flick("attack2",src)
     sleep(5)
     new/obj/Gmicon(locate(usr.x+3,usr.y+7,usr.z))
     sleep(5)
     new/obj/Gmicon(locate(usr.x+2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x-1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x-2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+2,usr.y-5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x-1,usr.y-6,usr.z))
     new/obj/Gmicon(locate(usr.x-2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y+2,usr.z))
     new/obj/Gmicon(locate(usr.x+2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     usr.invisibility = 0
     view(8) << "<b>[usr]: Heh, IM DONE FOOLING AROUND!!"
     view(usr,8) << "<b><font color = red>[usr] attacked [M] for [usr.rei * 8] damage!"
     usr.invisibility = 1
     M.health -= usr.rei * 9999999999
     flick("attack3",src)
     sleep(5)
     usr.invisibility = 0
     new/obj/Gmicon(locate(usr.x+6,usr.y+4,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y-6,usr.z))
     new/obj/Gmicon(locate(usr.x-5,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x-5,usr.y+5,usr.z))
     new/obj/Gmicon(locate(M.x+1,M.y,usr.z))
     new/obj/Gmicon(locate(M.x,M.y+1,usr.z))
     new/obj/Gmicon(locate(M.x-1,M.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+1,usr.z))
     new/obj/Gmicon(locate(usr.x+4,usr.y+2,usr.z))
     new/obj/Gmicon(locate(usr.x+2,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+3,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     new/obj/Gmicon(locate(usr.x+1,usr.y+5,usr.z))
     view(usr,8) << "<b><font color = red>[usr] attacked [M] for [usr.rei * 9999999999] damage!"
     usr.invisibility = 0
     usr.density = 1
     view(usr,8) << "<b>[usr]: Thats it your done. GET OUT OF MY FACE."
     usr.loc=locate(M.x,M.y+1,M.z)
     usr.dir = SOUTH
     view(usr,8) << "<b>[usr]: HERE I AM!"
     view(usr,8) << "<b>[M]: I...I....I CANT MOVE!?"
     sleep(3)
     M.Death(usr)
     M.frozen = 0
     usr.rundelay = 2
     sleep(25)
     usr.firing = 0

obj
 Gmicon
  name = "King Killer<font color = lime>"
  icon='GM_Trans.dmi'
  density = 1
  zer = 1
  New()
   ..()
   spawn
    sleep(10)
    src.icon_state="1"
    sleep(10)
    src.icon_state="2"
    sleep(10)
    src.icon_state="3"
    sleep(10)
    src.icon_state="2"
    sleep(10)
    src.icon_state=""
    sleep(5)
    del src



