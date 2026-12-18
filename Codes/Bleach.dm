client
	script = "<STYLE>BODY {background: black; font-size: 1;color: white}</STYLE>"

world
 New()
  bountohealth()
  shiban()
mob
	Stat()
	 statpanel("Stats")
	 if(statpanel("Stats"))
		 stat("Name: [src]")
		 stat("~~~~~~~~~~~~~~~Vitals~~~~~~~~~~~~~~")
		 stat("Level: [level]")
		 stat("Race: [race]")
		 if(usr.race=="Arrancar")
		 	stat("Number: [usr.number]")
		 stat("Health: [health]/[mhealth]")
		 stat("Reiatsu: [rei]/[mrei]")
		 stat("Attack: [attack]")
		 stat("Defence: [defence]")
		 stat("Reiatsu Power: [reiatsu]")
		 stat("Fatigue: [fatigue]%")
		 stat("Experience: [exp]/[mexp]")
		 stat("Flash Step Uses: [flashuse]")
		 stat("~~~~~~~~~~~~~~~Miscs~~~~~~~~~~~~~~")
		 stat("Money: [money]")
		 stat("Kills: [kills]")
		 stat("Deaths: [deaths]")
		 stat("Location: [src.x],[src.y],[src.z]")
		 if(usr.race=="Shinigami"||usr.race=="Vaizard")
		 	stat("Shikai Drain: [shikaidrain]")
		 	stat("Bankai Drain: [bankaidrain]")
		 	stat("Flash Step Uses: [flashuse]")
		 if(usr.race=="Vaizard")
		 	stat("Mask Time: [masktime]")

 	statpanel("Inventory")
  if(statpanel("Inventory"))
  	for(var/obj/O in contents)
   	stat(O)
  sleep(2)


  if(statpanel("Requirements"))
   statpanel("Requirements")
			stat("--------Espada Requirements-----")
			stat("Espada L  = level 80,000")
			stat("Espada 1 - 10  = Leader Chooses")
			stat("------Vaizard Requirements-------")
			stat("Vaizard L 80,000")
			stat("Vaizards 1 - 10 (Leader Chooses)")
			stat("------Captain Requirements-------")
			stat("Captain  Commander(Squad 1) 80,000")
			stat("Squad 2  Captain  = 50,000")
			stat("Squad 3  Captain = 50,000")
			stat("Squad 4  Captain = 50,000")
			stat("Squad 5  Captain = 50,000")
			stat("Squad 6  Captain = 50,000")
			stat("Squad 7  Captain = 50,000")
			stat("Squad 8  Captain = 50,000")
			stat("Squad 9  Captain = 50,000")
			stat("Squad 10 Captain = 50,000")
			stat("Squad 11 Captain = 50,000")
			stat("Squad 12 Captain = 50,000")
			stat("Squad 13 Captain = 50,000")
			stat("------Lieutenant Requirements -------")
			stat("Squad 1  Lieutenant  (Captain Chooses)")
			stat("Squad 2  Lieutenant  (Captain Chooses)")
			stat("Squad 3  Lieutenant  (Captain Chooses)")
			stat("Squad 4  Lieutenant  (Captain Chooses)")
			stat("Squad 5  Lieutenant  (Captain Chooses)")
			stat("Squad 6  Lieutenant  (Captain Chooses)")
			stat("Squad 7  Lieutenant  (Captain Chooses)")
			stat("Squad 8  Lieutenant  (Captain Chooses)")
			stat("Squad 9  Lieutenant  (Captain Chooses)")
			stat("Squad 10 Lieutenant  (Captain Chooses)")
			stat("Squad 11 Lieutenant  (Captain Chooses)")
			stat("Squad 12 Lieutenant  (Captain Chooses)")
			stat("Squad 13 Lieutenant  (Captain Chooses)")

var
 private = 0


var/list/profane = list("Connecting to byond://","games.byond.com","byond://","FUCK","FUCK","FUCK","FUCK","FU(K","jacka|ss","fuc)king","ga...y", "as..s","FONT","D.ick","st.fu","G.ay","<br>","/n","<p>","B itch","B1tch","fuc king",".com","http://","Bull$hit","ASS","FUcK","BiTcH","Fag","b1tch","shi t","s hit","sh it","STFU","stfu","moron","bis h","b ish","f u","bi sh","bish","http","idiots","spirm","bi tch","boobs","tits","breasts","vagina","mother","twat","fanny","penis","n00b","gay","dick","fucker","cunt","shit","asshole","nigger","cock","faggot","bitch","fag","biatch","bish","a$$hole","fuk","fck","fcuk","D0uche","semen","kracker","f a g","b i t c h","l o o s e r","g a y","n o o b","a s s","a s s h o l e","f u c k","c u n t")
var/list/tags = list("<font")
var/Banned_Ip_list[0]
var/log = 0
mob/proc/filter_(T as text, var/list/L)
	for(var/O in L)
		if(findtext(T,O))
			return TRUE
mob/proc/spamcheck()
	if(src.spamcheck >= 5)
		return TRUE
	else
		src.spamcheck += 1
		spawn(10)
		src.spamcheck -= 1
proc/ipban(address)
	if(!Banned_Ip_list.Find(address) && address &&address!="localhost" &&address!="127.0.0.1")
		Banned_Ip_list.Add(address)
proc/scan(mob/M in world)
	var/mob/player
	for(player in world)
		if(player.client && player != M)
			return TRUE
			break
		else
			return


mob
	proc
		profane()
			src << "<b>Access Denied!"
		html()
			src << "<b>Access Denied!"







mob/var/GM=0




client
	North()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,NORTH)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,NORTH)
			else
				..()

		else
			return 0
	South()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,SOUTH)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,SOUTH)
		 else
				..()

		else
			return 0
	East()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,EAST)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,EAST)
			else
				..()

		else
			return 0
	West()
		if(usr.renjibankai)
		 if(usr.retract)
		  return
			for(var/mob/zabimaru/P in world)
			 if(P.owner == usr)
			 	if(!P.frozen)
			 		step(P,WEST)
			 		usr.zabitimes += 1
			 		if(usr.zabitimes >= 35)
			 		 P.moving = 0
			 		 usr.retract = 1
			 		 loop
			 		  step_towards(P,usr)
			 		  for(var/obj/zabtrail/M in oview(P,1))
			 		   del M
			 		  for(var/mob/M in oview(P,1))
			 		   if(M == usr)
			 		    usr.zabitimes = 1
			 		  sleep(1)
			 		  if(P)
			 		   P.moving = 0
			 		   usr.zabitimes -= 1
			 		   if(usr.zabitimes == 0)
			 		    usr.retract = 0
			 		    for(var/obj/zabtrail/M in world)
			 		     if(M.owner == P)
			 		      del M
			  		  else
			  		   goto loop
			 		return
		if(!usr.moving)
			if(!usr.frozen)
				step(usr,WEST)
			else
				..()
		else
			return 0

