//CHECK
obj
 ooc
		name = "OOC"
		icon = 'bars.dmi'
		screen_loc = "3,1"
		icon_state = "ooc"
		layer = MOB_LAYER+100
		Click()
		 var/msg=input("What do you wish to OOC?","OOC")as text
		 if(usr)
    var/list/L
  	 L = list("font size","font color")
  	 for(var/H in L)
  	 	if(findtext(msg,H))
  	 		alert("No html in text!")
  	 		return
  	 if(usr.GM<4)
  	 	if(usr.muted)
  	 		alert("You are muted!")
  	 		return
  	 if(msg == "")
  	  return
  	 if(!worldC)
  	 	alert("The world is muted!")
  	 	return
  	 if(length(msg) >= 2000)
  	 	alert("Your message is too long.")
  	 	return
  	 if(usr.filter_(msg,tags) == TRUE)
  	 	usr.html()
  	 	return
  	 if(usr.filter_(msg,profane) == TRUE)
  	 	usr.profane()
  	 	return
  	 else
  	 	if(usr.spamcheck == TRUE)
  	 		usr << "<b>Please wait before talking again."
  	 		return
  	 	else
  	 		usr.spamcheck()
  	 		if(!AFKcheckin)
     	 for(var/mob/M in world)
    		  if(M.OOC)
    		   if(usr.GM >= 1)
    		    if(usr.race == "Quincy"||usr.race == "Sado"||usr.race == "Inoue"||usr.race == "Bounto"||usr.race == "Human"||usr.race == "Espada"||usr.race == "Sard"||usr.race == "Quinzard"||usr.race == "Hollow"||usr.race == "Inner Hollow"||usr.race == "Inozard"||usr.race == "Bountard")
    		   	 M << "<B><FONT COLOR='red'>[usr.guild_name]<FONT COLOR=red><font color=red>{Admin}</font><font color=red>[usr.rank]{[usr.race]}[usr] OOC<font color=silver>: [msg]"
    		   	if(usr.race == "Vaizard")
    		   	 M << "<B><FONT COLOR='red'>[usr.guild_name]<FONT COLOR=red><font color=red>{Admin}</font><font color=red>[usr.rank]{Vaizard}[usr] OOC<font color=silver>: [msg]"
    		   	if(usr.race == "Arrancar")
    		   	 M << "<B><FONT COLOR='red'>[usr.guild_name]<FONT COLOR=red><font color=red>{Admin}</font><font color=red>[usr.rank]{Arrancar}[usr] OOC<font color=silver>: [msg]"
    		   	if(usr.race == "Shinigami")
    		   	 M << "<B><FONT COLOR='red'>[usr.guild_name]<FONT COLOR=red><font color=red>{Admin}</font><font color=red>[usr.rank]{Shinigami}<FONT COLOR=red>{Squad [usr.squad] [usr.status]}<FONT COLOR=red>[usr] OOC<font color=silver>: [msg]"
    		   if(usr.GM == 0)
    		    if(usr.race == "Quincy"||usr.race == "Sado"||usr.race == "Inoue"||usr.race == "Bounto"||usr.race == "Human"||usr.race == "Espada"||usr.race == "Sard"||usr.race == "Quinzard"||usr.race == "Hollow"||usr.race == "Inner Hollow"||usr.race == "Inozard"||usr.race == "Bountard")
    		   	 M << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
    		   	if(usr.race == "Vaizard")
    		   	 M << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])(Vaizard)[usr] OOC<font color=silver>: [msg]"
    		   	if(usr.race == "Arrancar")
    		   	 M << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])(Arrancar)[usr] OOC<font color=silver>: [msg]"
    		   	if(usr.race == "Shinigami")
    		   	 M << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])(Shinigami)<FONT COLOR=yellow>(Squad [usr.squad] [usr.status])<FONT COLOR=green>[usr] OOC<font color=silver>: [msg]"
    		else
    		 if(usr.GM > 0)
    		  if(usr.GM == 1)
  		  	  usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=red>(Trial Enforcer)([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
  		  	 if(usr.GM == 2)
  		  	  usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=red>(Enforcer)([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
  		    if(usr.GM == 3)
  		  	  usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=red>(Admin)([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
  		    if(usr.GM == 4)
  		  	  usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=red>(Master Admin)([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
        if(usr.GM >= 5)
   	  	  usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=red>(Owner)([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
       	usr.checking = 0
       if(usr.GM == 0)
     		 if(usr.race == "Quincy"||usr.race == "Sado"||usr.race == "Inoue"||usr.race == "Bounto"||usr.race == "Human"||usr.race == "Espada"||usr.race == "Sard"||usr.race == "Quinzard"||usr.race == "Ino"||usr.race == "Hollow")
     		  usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])([usr.race])[usr] OOC<font color=silver>: [msg]"
  	  	 	if(usr.race == "Vaizard")
  	    	 usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])(Vaizard)[usr] OOC<font color=silver>: [msg]"
  	    	if(usr.race == "Arrancar")
 		    	 usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])(Arrancar)[usr] OOC<font color=silver>: [msg]"
 		    	if(usr.race == "Shinigami")
 		    	 usr << "<B><FONT COLOR='#4d9ae6'>[usr.guild_name]<FONT COLOR=green>([usr.rank])(Shinigami)<FONT COLOR=yellow>(Squad [usr.squad] [usr.status])<FONT COLOR=green>[usr] OOC<font color=silver>: [msg]"
        usr.checking = 0
 say
		name = "Say"
		icon = 'bars.dmi'
		screen_loc = "4,1"
		icon_state = "say"
		layer = MOB_LAYER+100
		Click()
		 var/msg=input("What do you wish to say?","Talk")as text
		 if(usr)
		  if(usr.muted)
		   alert("You are muted!")
			 	return
			 if(msg == "")
			 	return
			 if(usr.filter_(msg,tags) == TRUE)
			 	usr.html()
			 	return
			 if(usr.filter_(msg,profane) == TRUE)
			 	usr.profane()
			 	return
			 if(length(msg) >= 200)
			 	alert("Your message is too long.")
			 	return
			 else
			 	view(usr,8) << "<b><font color=silver>[usr]: [msg]"
			 	text2file("[time2text(world.realtime)]:[usr] says, [msg]","log.txt")
	whisper
		name = "Whisper"
		icon = 'bars.dmi'
		screen_loc = "5,1"
		icon_state = "whisper"
		layer = MOB_LAYER+100
		Click()
		 if(usr.muted)
 	 	alert("You are muted!")
   	return
		 var/varPeople = list()
		 for(var/mob/T in world)
 			varPeople += T
  	var/M = input("Who would you wish to whisper to?","Boot") in varPeople + list("Cancel")
 		if(M == "Cancel")
 			return
   var/msg=input("What do you wish to whisper to [M]?")as text
   if(M == usr)
    M <<"<b><font size = 1>You cannot whisper to yourself"
    return
   if(length(msg) >= 200)
	  	alert("Your message is too long.")
	  	return
   else
    usr <<"<b><font size = 1><font color = white>You whisper to [M]:<font color = white> [msg]"
    M <<"<b><font size = 1><font color = white>[usr] whisper to [M]:<font color = white> [msg]"



obj
 save
		name = "Save"
		icon = 'bars.dmi'
		screen_loc = "12,1"
		icon_state = "save"
		layer = MOB_LAYER+101
		Click()
		 var/savefile/save
			save = new ("players/[usr.key]")
			save["mob"] << usr
		 save["x"] << usr.x
		 save["y"] << usr.y
		 save["z"] << usr.z
			usr << "<font color=red><b>Your game has been saved!"



obj
 rest
		name = "Rest"
		icon = 'bars.dmi'
		screen_loc = "6,1"
		icon_state = "rest"
		layer = MOB_LAYER+100
		Click()
		 if(usr.firing)
				return
			if(usr.frozen)
			 return
			if(usr.bowon)
			 usr << "<b>Please remove your bow!"
			 return
			if(usr.resting == 0)
				if(usr.health >= usr.mhealth&&usr.rei >= usr.mrei&&usr.fatigue <= 0)
					usr<<"<b>You do not need to rest."
					return
				usr<<"<b>You begin to rest and take a deep breath as you sleep."
				usr.resting=1
				usr.frozen = 1
				usr.firing = 1
				usr.canattack = 0
				usr.icon_state = "rest"
				sleep(10)
				if(usr != null)
				 if(usr.resting == 1)
		 	  if(usr.health < usr.mhealth)
		 	 	 usr.health = usr.mhealth
		 	 	if(usr.rei < usr.mrei)
		 	 	 usr.rei = usr.mrei
		 	 	usr.fatigue = 0
		    usr << "<b>You have finished resting you are full of energy now."
		    usr.frozen = 0
		    usr.resting = 0
		    usr.firing = 0
		    usr.canattack = 1
		    usr.icon_state = ""
		 	 	return
obj
 bow
  name = "Bow"
		icon = 'bars.dmi'
		screen_loc = "7,1"
		icon_state = "bow"
		layer = MOB_LAYER+100
		Click()
		 if(usr.safe)
		  usr << "<b>You are in safe zone!"
		  return
		 if(!usr.bowon)
		  usr.bowon = 1
		  if(usr.sanrei)
		   usr.overlays += 'quincybow2.dmi'
		  if(usr.bowtype == "strong")
		   usr.overlays += 'strongbow.dmi'
		   usr.overlays -= 'quincybow2.dmi'
		   usr.overlays -= 'quincybow.dmi'
		   usr.overlays -= 'redbow.dmi'
		  if(usr.bowtype == "red")
		   usr.overlays -= 'strongbow.dmi'
		   usr.overlays -= 'quincybow2.dmi'
		   usr.overlays -= 'quincybow.dmi'
		   usr.overlays += 'redbow.dmi'
		  else
		   usr.overlays += 'quincybow.dmi'
		  usr.icon_state = "hold"
		  usr << "<b>You energize your bow!"
		 else
		  usr.bowon = 0
		  usr.overlays -= 'quincybow.dmi'
		  usr.overlays -= 'quincybow2.dmi'
		  usr.overlays -= 'strongbow.dmi'
		  usr.overlays -= 'redbow.dmi'
		  usr.icon_state = ""
		  usr << "<b>You release your bow!"
obj
 final
  name = "Final"
		icon = 'bars.dmi'
		screen_loc = "8,1"
		icon_state = "final"
		layer = MOB_LAYER+100
		Click()
		 if(usr.safe)
		  usr << "<b>You are in safe zone!"
		  return
		 if(!usr.bowon)
		  return
		 if(!usr.gotfinal2)
		  if(!usr.finalb)
		   usr.overlays += 'quincyfinal.dmi'
		   usr.overlays += /obj/wing1
		   usr.overlays += 'quincyfinalwing.dmi'
		   usr.finalb = 1
		   usr.rundelay = 0
		   usr << "<b>You power up fully!"
		  else
		   usr.overlays -= 'quincyfinal.dmi'
		   usr.overlays -= /obj/wing1
		   usr.overlays -= 'quincyfinalwing.dmi'
		   usr.finalb = 0
		   usr.rundelay = 2
		   usr << "<b>You release your power!"
		 else
		  if(!usr.finalb)
		   usr.finalb = 1
		   usr.rundelay = 0
		   usr.overlays += 'quincybow3.dmi'
		   usr << "<b>You power up fully!"
		  else
		   usr.finalb = 0
		   usr.rundelay = 2
		   usr.overlays -= 'quincybow3.dmi'
		   usr.overlays -= 'quincyfinal.dmi'
		   usr.overlays -= /obj/wing1
		   usr.overlays -= 'quincyfinalwing.dmi'
		   usr << "<b>You release your power!"
obj
 wing1
  icon = 'quincyfinalwing.dmi'
  icon_state = "1"
  pixel_x = -32
obj
 arm
		name = "Arm"
		icon = 'bars.dmi'
		screen_loc = "7,1"
		icon_state = "arm"
		layer = MOB_LAYER+100
		Click()
		 if(usr.safe)
		  usr << "<b>You are in safe zone!"
		  return
		 if(usr.devil)
		  return
		 if(!usr.armon)
		  usr.armon = 1
		  usr.verbs += new /mob/chad/verb/Power_Blast()
		  if(usr.level < 80)
		   usr.overlays += 'chadarm.dmi'
		   view(usr,8) << "<b>[usr] put on his Brazo Derecha de Gigante!"
		   usr.attack += 1500
		   usr.defence += 800
		   return
		  if(usr.level < 140)
		   usr.overlays += 'chadarm2.dmi'
		   usr.verbs += new /mob/chad/verb/El_Directo()
		   view(usr,8) << "<b>[usr] put on his Brazo Derecha de Gigante!"
		   usr.attack += 3000
		   usr.defence += 1200
		   return
		  if(usr.level < 500)
		   usr.overlays += 'chadarm2.dmi'
		   usr.overlays += 'chadarm3.dmi'
		   usr.verbs += new /mob/chad/verb/El_Directo()
		   view(usr,8) << "<b>[usr] put on his Brazo Derecha de Gigante and Brazo Izquierda del Diablo!"
		   usr.attack += 3000
		   usr.defence += 1500
		   return
		  else
		   usr.overlays += 'chadarm2.dmi'
		   usr.overlays += 'chadarm3.dmi'
		   usr.verbs += new /mob/chad/verb/El_Directo()
		   usr.verbs += new /mob/chad/verb/La_Muerte()
		   usr.verbs += new /mob/chad/verb/Diablo_Besar()
		   //usr.verbs += new /mob/chad/verb/Rage_of_the_Devil()
		   view(usr,8) << "<b>[usr] put on his Brazo Derecha de Gigante and his Brazo Izquierda del Diablo!"
		   usr.attack*=5
		   usr.chadref = 1
		   usr.defence*=5
		   return
		 else
		  usr.armon = 0
		  usr.attack = usr.mattack
		  usr.defence =usr.mdefence
		  usr.verbs -= new /mob/chad/verb/La_Muerte()
		  //usr.verbs -= new /mob/chad/verb/Rage_of_the_Devil()
		  usr.verbs -= new /mob/chad/verb/Diablo_Besar()
		  usr.verbs -= new /mob/chad/verb/Power_Blast()
		  usr.verbs -= new /mob/chad/verb/El_Directo()
		  usr.overlays -= 'chadarm2.dmi'
		  usr.overlays -= 'chadarm3.dmi'
		  usr.overlays -= 'chadarm.dmi'
		  usr.chadref = 0
		  usr.overlays -= 'chadarm2.dmi'
		  usr.overlays -= 'chadarm3.dmi'
		  usr.overlays -= 'chadarm.dmi'
obj
 summon
		name = "Summon Doll"
		icon = 'bars.dmi'
		screen_loc = "7,1"
		icon_state = "summon"
		layer = MOB_LAYER+100
		Click()
		 if(usr.safe)
		  usr << "<b>You are in safe zone!"
		  return
		 if(!usr.inshikai)
		  usr.inshikai = 1
		  view(8) << "<b>[usr]: [usr.swordcall], [usr.swordname]!"
	   if(usr.stype == "Wind")
	    if(!usr.bankai)
	     usr.attack = usr.mattack * 1.3
	     usr.overlays += 'bountowindsword.dmi'
	     usr.verbs += new /mob/getsuga/verb/getsuga2()
	    else
	     usr.attack = usr.mattack * 1.7
	     usr.overlays += 'bountowindsword2.dmi'
	     usr.verbs += new /mob/getsuga/verb/getsuga2()
	   if(usr.stype == "Sword")
	    if(!usr.bankai)
	     usr.overlays += 'sword.dmi'
	     usr.rundelay = 0
	     usr.attack = usr.mattack * 1.5
	    else
	     usr.overlays += 'bountoyoshi.dmi'
	     usr.verbs += new /mob/yoshi/verb/Life_Shaver()
	     usr.attack = usr.mattack * 2
	     usr.rundelay = 0
	   if(usr.stype == "Fire")
	    if(!usr.bankai)
	     usr.verbs += new /mob/fire/verb/Fire_Ball()
	     usr.overlays += /obj/faura1
		    usr.overlays += /obj/faura2
	     usr.overlays += /obj/faura3
	     usr.overlays += /obj/faura4
	     usr.overlays += /obj/faura5
	     usr.overlays += /obj/faura6
	     usr.overlays += /obj/faura7
	     usr.overlays += /obj/faura8
	     usr.underlays += 'bountofire.dmi'
	    else
	     usr.overlays += /obj/faura1
		    usr.overlays += /obj/faura2
	     usr.overlays += /obj/faura3
	     usr.overlays += /obj/faura4
	     usr.overlays += /obj/faura5
	     usr.overlays += /obj/faura6
	     usr.overlays += /obj/faura7
	     usr.overlays += /obj/faura8
	     usr.underlays += 'bountofire.dmi'
	     usr.verbs += new /mob/fire/verb/Fire_Ball()
	     usr.icon = 'bountofireman.dmi'
	     usr.defence = usr.mdefence * 1.5
	     usr.rundelay = 0
	   if(usr.stype == "Water")
	    if(!usr.bankai)
	     usr.underlays += 'waterbounto.dmi'
	    else
	     usr.icon = 'waterbounto.dmi'
	     usr.defence = usr.mdefence * 1.5
	     usr.rundelay = 0
	   if(usr.stype == "Metal")
	    if(!usr.bankai)
	     usr.attack = usr.mattack * 1.5
	     usr.verbs += new /mob/metal/verb/Metal_Ball()
	     usr.overlays += /obj/maura1
		    usr.overlays += /obj/maura2
	     usr.overlays += /obj/maura3
	     usr.overlays += /obj/maura4
	     usr.overlays += /obj/maura5
	     usr.overlays += /obj/maura6
	     usr.overlays += /obj/maura7
	     usr.overlays += /obj/maura8
	     usr.underlays += 'bountometal.dmi'
	    else
	     usr.attack = usr.mattack * 2.2
	     usr.verbs += new /mob/metal/verb/Metal_Ball()
	     usr.overlays += /obj/maura1
		    usr.overlays += /obj/maura2
	     usr.overlays += /obj/maura3
	     usr.overlays += /obj/maura4
	     usr.overlays += /obj/maura5
	     usr.overlays += /obj/maura6
	     usr.overlays += /obj/maura7
	     usr.overlays += /obj/maura8
	     usr.underlays += 'bountometal.dmi'
	  else
	   usr.inshikai = 0
	   usr.attack = usr.mattack
	   usr.overlays -= 'sword.dmi'
	   usr.overlays -= 'sword.dmi'
	   usr.icon = 'base.dmi'
	   usr.overlays -= /obj/faura1
		  usr.overlays -= /obj/faura2
	   usr.overlays -= /obj/faura3
	   usr.overlays -= /obj/faura4
 	  usr.overlays -= /obj/faura5
    usr.overlays -= /obj/faura6
    usr.overlays -= /obj/faura7
    usr.overlays -= /obj/faura8
    usr.overlays -= /obj/maura1
		  usr.overlays -= /obj/maura2
	   usr.overlays -= /obj/maura3
	   usr.overlays -= /obj/maura4
    usr.overlays -= /obj/maura5
    usr.overlays -= /obj/maura6
    usr.overlays -= /obj/maura7
    usr.defence = usr.mdefence
    usr.overlays -= /obj/maura8
    usr.underlays -= 'bountometal.dmi'
    usr.underlays -= 'bountofire.dmi'
	   usr.overlays -= 'bountowindsword.dmi'
	   usr.overlays -= 'bountowindsword2.dmi'
	   usr.verbs -= new /mob/yoshi/verb/Life_Shaver()
	   usr.verbs -= new /mob/getsuga/verb/getsuga2()
obj
 shikai
		name = "Shikai"
		icon = 'bars.dmi'
		screen_loc = "7,1"
		icon_state = "shikai"
		layer = MOB_LAYER+100
		Click()
		 if(usr.safe)
		  usr << "<b>You are in safe zone!"
		  return
		 if(!usr.swordon)
		  return
		 if(usr.rei <= 0&&!usr.inshikai)
		  usr << "<b>Your reiatsu is too low!"
		  return
		 if(!usr.inshikai)
		  if(usr.inbankai == 0)
		   usr.inshikai = 1
		   view(8) << "<b>[usr]: [usr.swordcall], [usr.swordname]!"
		   if(usr.stype == "Kira")
		    if(!usr.bankai)
		     usr.overlays -= 'sword.dmi'
		     usr.overlays -= 'sword.dmi'
		     usr.overlays += 'kirashikaiun.dmi'
		     usr.kirashi = 1
		    else
		     usr.overlays -= 'sword.dmi'
		     usr.overlays += 'kirashikai.dmi'
		     usr.kirashi = 2
		   if(usr.stype == "Yumichika")
		    if(!usr.bankai)
		     usr.overlays -= 'sword.dmi'
		     usr.overlays += 'yumichikashikaiun.dmi'
		    else
		     usr.overlays -= 'sword.dmi'
		     usr.overlays += 'yumichikashikai.dmi'
		     usr.attack = usr.mattack * 1.5
		     usr.verbs += new /mob/yumichika/verb/Cyclone_Slash()
		   if(usr.stype == "Hinamori")
		    usr.overlays -= 'sword.dmi'
		    usr.verbs += new /mob/kido/verb/Power_Burst()
		    usr.overlays -= 'sword.dmi'
		    usr.overlays += 'hinamorishikai.dmi'
		   if(usr.stype == "Rukia")
		    usr.overlays -= 'sword.dmi'
		    usr.overlays += 'rukiashikai.dmi'
		   if(usr.stype == "Aizen")
		   	view(usr,8) << "<b> [usr]:Prepare to Die Fool , Im going invisible!"
		    usr.invisibility = 50
		    usr.attack *= 1.7
		    spawn(100)
		    usr.invisibility = 0
		    usr.attack = usr.mattack
		    usr.inshikai = 0
		   if(usr.stype == "Jiroubou")
		    usr.controlbug = 1
		    if(!usr.bankai)
		     var/Q = new/mob/shuriken(locate(usr.x+2,usr.y,usr.z))
 	 	   var/W = new/mob/shuriken(locate(usr.x+2,usr.y-2,usr.z))
 	 	   var/E = new/mob/shuriken(locate(usr.x-2,usr.y,usr.z))
 	 	   Q:owner = usr
 	 	   W:owner = usr
 	 	   E:owner = usr
		    else
		     var/Q = new/mob/shuriken(locate(usr.x+2,usr.y,usr.z))
	  	   var/E = new/mob/shuriken(locate(usr.x+2,usr.y+2,usr.z))
	  	   var/T = new/mob/shuriken(locate(usr.x+2,usr.y-2,usr.z))
	  	   var/S = new/mob/shuriken(locate(usr.x-2,usr.y+2,usr.z))
	  	   var/G = new/mob/shuriken(locate(usr.x-2,usr.y-2,usr.z))
	  	   var/H = new/mob/shuriken(locate(usr.x-2,usr.y,usr.z))
	  	   Q:owner = usr
	  	   E:owner = usr
	  	   T:owner = usr
	  	   S:owner = usr
	  	   G:owner = usr
	  	   H:owner = usr
		   if(usr.stype == "Byakuya")
		    usr.frozen = 1
		    usr.overlays += 'kageyoshi.dmi'
		    sleep(3)
		    new/obj/senbonscatter(usr.loc)
		    usr.dir = SOUTH
		    usr.overlays -= 'sword.dmi'
		    sleep(9)
		    if(usr.inshikai)
		     usr.frozen = 0
		     usr.controlbug = 1
		     usr.overlays += 'byakuyashikaisword.dmi'
		     usr.overlays -= 'kageyoshi.dmi'
 	 	   var/Q = new/mob/pedals(usr.loc)
 	 	   var/W = new/mob/pedals(usr.loc)
 	 	   var/E = new/mob/pedals(usr.loc)
 	 	   var/R = new/mob/pedals(usr.loc)
 	 	   var/T = new/mob/pedals(usr.loc)
 	 	   Q:owner = usr
 	 	   var/T2 = new/mob/pedals(usr.loc)
 	 	   T2:owner = usr
 	 	   var/T3 = new/mob/pedals(usr.loc)
 	 	   T3:owner = usr
 	 	   W:owner = usr
 	 	   E:owner = usr
 	 	   R:owner = usr
 	 	   T:owner = usr
 	   if(usr.stype == "Renji")
		    usr.overlays -= 'sword.dmi'
		    usr.overlays += 'renjishikai.dmi'
		    usr.renjishikai = 1
		   if(usr.stype == "Ikkaku")
		    usr.overlays -= 'sword.dmi'
		    usr.overlays -= 'sword.dmi'
		    usr.overlays += 'ikkakushikai.dmi'
		    usr.ikkakushikai = 1
		   if(usr.stype == "Zaraki")
		    usr.overlays -= 'sword.dmi'
		    usr.overlays -= 'sword.dmi'
		    usr.overlays += 'zarakishikai.dmi'
		    usr.underlays += 'zarakiaura2.dmi'
		    usr.attack = usr.mattack * 1.8
		    usr.defence = usr.mdefence * 1.8
		    usr.rundelay = 3
		    for(var/mob/M in oview(3))
	 	    step_away(M,usr,5)
		   if(usr.stype == "Mayuri")
		    usr.overlays -= 'sword.dmi'
		    usr.overlays += 'mayurishikai.dmi'
		   if(usr.stype == "Hitsugaya")
		    usr.verbs += new /mob/hitsu/verb/shoot()
     if(usr.stype == "Arrancar")
      usr.overlays += 'arrancarshikai.dmi'
      usr.attack = usr.mattack * 1.6
      usr.defence = usr.mdefence * 1.6
     if(usr.stype == "Arrancar3")
      usr.overlays += 'arrancarshikai1.dmi'
      usr.attack = usr.mattack * 1.8
      usr.defence = usr.mdefence * 1.8
     if(usr.stype == "Arrancar4")
      usr.overlays += 'arrancarshikai2.dmi'
      usr.attack = usr.mattack * 2.6
      usr.defence = usr.mdefence * 2.6
     if(usr.stype == "Arrancar2")
      usr.overlays += 'ARRACAR2.dmi'
      usr.attack = usr.mattack * 2.4
      usr.defence = usr.mdefence * 2.4
     if(usr.stype == "Risa")
      usr.overlays += 'Risabankai.dmi'
      usr.attack = usr.mattack * 4
      usr.defence = usr.mdefence * 4
     if(usr.stype == "Grimmjow")
      usr.overlays += 'Grimmjow.dmi'
      usr.attack = usr.mattack * 2.8
      usr.defence = usr.mdefence * 2.8
      usr.inshikai = 1
     if(usr.stype == "Urahara")
      usr.overlays += 'Behime.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.attack = usr.mattack * 1.7
      usr.defence = usr.mdefence * 1.7
      usr.verbs += /mob/getsuga/verb/getsuga3
      usr.verbs += /mob/urahara/verb/Blood_Mist
      usr.shikaidrain = 0
      usr.bankaidrain = 0
     if(usr.stype == "Kaiens")
      usr.overlays += 'Kain Shikai.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.attack = usr.mattack * 2.1
      usr.defence = usr.mdefence * 2.3
     if(usr.stype == "Shonshui")
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays+= 'Shonsui2.dmi'
      usr.attack = usr.mattack * 2.0
      usr.defence = usr.mdefence * 2.0
      usr.shikaidrain = 0
      usr.bankaidrain = 0
     if(usr.stype == "Yammamoto")
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays+= 'Yama Sword2.dmi'
      usr.attack = usr.mattack * 2.0
      usr.defence = usr.mdefence * 2.0
      usr.shikaidrain = 0
      usr.bankaidrain = 0
     if(usr.stype == "Tousen")
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays+= 'tousen zanpaktou.dmi'
      usr.attack = usr.mattack * 1.8
      usr.defence = usr.mdefence * 1.8
      usr.shikaidrain = 0
      usr.bankaidrain = 0
     if(usr.stype == "Ukitake")
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays+= 'Ukitake2.dmi'
      usr.attack = usr.mattack * 1.6
      usr.defence = usr.mdefence * 1.6
      usr.shikaidrain = 0
      usr.bankaidrain = 0
     if(usr.stype == "Speacial")
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays+= 'ejshikai.dmi'
      usr.attack = usr.mattack * 3.5
      usr.defence = usr.mdefence * 3.5
      usr.shikaidrain = 0
      usr.bankaidrain = 0
     if(usr.stype == "Hisagi")
      usr.overlays -= 'sword.dmi'
      usr.overlays -= 'sword.dmi'
      usr.overlays+= 'hisagishikai.dmi'
      usr.attack = usr.mattack * 1.9
      usr.defence = usr.mdefence * 1.9
      usr.rundelay = 0
      usr.verbs += /mob/Hisagi/verb/Needle
      usr.shikaidrain = 0
      usr.bankaidrain = 0
	  else
	   usr.inshikai = 0
	   usr.renjishikai = 0
	   usr.ikkakushikai = 0
	   usr.attack = usr.mattack
	   usr.overlays += 'sword.dmi'
	   usr.verbs -= new /mob/kido/verb/Power_Burst()
	   usr.verbs -= new /mob/yumichika/verb/Cyclone_Slash()
	   usr.verbs -= /mob/urahara/verb/Blood_Mist
	   usr.overlays -= 'ichigoshikai(2).dmi'
	   usr.overlays -= 'ikkakushikai.dmi'
	   usr.invisibility = 0
	   usr.overlays -= 'arrancarshikai1.dmi'
	   usr.overlays -= 'arrancarshikai2.dmi'
	   usr.overlays -= 'ikkakushikai.dmi'
	   usr.overlays -= 'ikkakushikai.dmi'
	   usr.overlays -= 'Shonsui2.dmi'
	   usr.defence = usr.mdefence
	   usr.overlays -= 'ejshikai.dmi'
	   usr.icon = 'base.dmi'
	   usr.verbs -= new /mob/hitsu/verb/shoot()
	   usr.overlays -= 'Kain Shikai.dmi'
	   usr.overlays -= 'renjishikai.dmi'
	   usr.overlays -= 'rukiashikai.dmi'
	   usr.overlays -= 'yumichikashikai.dmi'
	   usr.overlays -= 'yumichikashikaiun.dmi'
	   usr.overlays -= 'kirashikai.dmi'
	   usr.overlays -= 'zarakishikai.dmi'
	   usr.overlays -= 'kirashikaiun.dmi'
	   usr.overlays -= 'tousen zanpaktou.dmi'
	   usr.overlays -= 'kirashikaiun.dmi'
	   usr.overlays -= 'kirashikai.dmi'
	   usr.overlays -= 'byakuyashikaisword.dmi'
	   usr.overlays -= 'hinamorishikai.dmi'
	   usr.overlays -= 'mayurishikai.dmi'
	   usr.overlays -= 'Behime.dmi'
	   usr.overlays -= 'Yama Sword2.dmi'
	   usr.verbs -= /mob/getsuga/verb/getsuga3
	   usr.verbs -= /mob/Hisagi/verb/Needle
	   usr.underlays =0
	   usr.rundelay = 2
	   usr.overlays -= 'hinamorishikai.dmi'
	   for(var/mob/pedals/M in world)
	    if(M.owner == usr)
	     del M
	   for(var/mob/shuriken/M in world)
	    if(M.owner == usr)
	     del M
	   usr.controlbug = 0
obj
 EJ
  icon = 'ejorgleaderwings.dmi'
  icon_state = "1"
  pixel_x = -32
obj
 EJ2
  icon = 'ejorgleaderwings.dmi'
  icon_state = "2"
  pixel_x = 32

obj
 help
		name = "Help"
		icon = 'bars.dmi'
		screen_loc = "11,1"
		icon_state = "help"
		layer = MOB_LAYER+101
		Click()
   var/helptext = {"
		 <html>
		 <STYLE>BODY {font-family: Arial;font-size: 10px}</STYLE>
		 <head>
		 <BODY>
		 <title>Techniques V3.3</title>
		 </head>
		 <body bgcolor=#000000 text=#f5f5f5>
		 <center><h2>Help<br></h2>

 		<center><font size = 5>Moves</font><br>
   <font size = 2>Races<br></font>
   Shinigami and Quincy needs you to be over level 150 and Inoue and Sado needs you to be over level 120. Bountos level 100 and Hollows have no level requirement.<br>
   Shinigami: Talk to Shinigami Teacher(In soul society, follow the map for directions) or get a Shinigami to do Soul Burial on you.<br>
   Quincy: Talk to Quincy Veteran(In Quincy Tower, follow the map for instructions)<br>
   Hollow: Get killed by a hollow as human and you will get a choice or get devoured by a player(no choice)<br>
   Bounto: Talk to Rantao(In soul society, read map)
   Inoue: Choose Reiatsu type when training with Urahara<br>
   Sado: Choose Power type when training with Urahara<br>
   Arrancar: Level 120 Menos Grandes<br>
   Vaizard: Take the Shinji training(Hint:Lvl 4000 and up)<br>
   <font size = 2>Shinigami<br></font>
   Shunpo: Level 45
   Byakurai: 600 Reiatsu Power<br>
 		Sai: 550 Reiatsu Power<br>
 		Shakkahou: 1480 Reiatsu Power<br>
 		Soukatsui: 2200 Reiatsu Power<br>
 		Rikujoukourou: 2800 Reiatsu Power<br>
 		Raikouhou: 3000 Reiatsu Power<br>
 		Shikai: Level 200<br>
 		Bankai: Level 300<br>
 		<font size = 2>Quincy<br></font>
 		Hirenhyaku: Level 45<br>
 		Haizen: Level 55<br>
 		Sanrei Glove: Level 65<br>
 		Gritz: Level 85<br>
 		Volcore: Level 100<br>
 		Final Form: Level 200<br>
 		Final Form 2: Level 350
 		Sprenger: Level 160<br>
 		Ransoutengai: Level 200<br>
 		<font size = 2>Hollow<br></font>
 		Garganta<br>
 		Strong Hollow Form: Level 120<br>
 		Cero: Level 45<br>
 		Menos Form: Level 220<br>
 		Gran Rey Cero: Level 80<br>
 		Adjchuda: Level 300<br>
 		Vasto Lorde: Level 350<br>
 		<font size = 2>Arrancar<br></font>
 		Sonido: At least Meno Form<br>
 		Gran Rey Cero: 135<br>
 		Shikai: Level 150<br>
 		<font size = 2>Vaizard<br></font>
 		Shunpo<br>
 		Cero<br>
 		Gran Rey Cero<br>
 		Hollow Mask<br>
 		<font size = 2>Inoue<br></font>
 		Santen Kessun<br>
 		Hirenhyaku: Level 45<br>
 		Koten Zanshun: Level 80<br>
 		Souten Kissun: Level 140<br>
 		<font size = 2>Sado<br></font>
 		Brazo Derecha de Gigante<br>
 		Sonido: Level 45<br>
   Brazo Derecha de Gigante Released:80<br>
   Brazo Izquierda del Diablo:140<br>
   El Cuerpo Dliga: 500<br>
 		<font size = 2>Bounto<br></font>
 		Bitto: Level 30 - WIP<br>
 		Shunpo: Level 45<br>
 		Doll: Level 65<br>
 		Seal Release: Level 80 - WIP<br>
 		Doll Mastery: Level 150<br>
 		<p>
 		<br>
 		</body>
  		</html>
	 	"}
	  usr << browse(helptext)
obj
 bankai
		name = "Bankai"
		icon = 'bars.dmi'
		screen_loc = "8,1"
		icon_state = "bankai"
		layer = MOB_LAYER+100
		Click()
		 if(usr.safe)

		  usr << "<b>You are in safe zone!"
		  return
		 if(!usr.swordon)
		  return
		 if(usr.rei <= 0&&!usr.inbankai)
		  usr << "<b>Your reiatsu is too low!"
		  return
		 if(!usr.inbankai)
		  if(usr.inshikai)
		   if(usr.frozen)
		    return
		   usr.inbankai = 1
		   usr.inshikai = 0
		   usr.overlays += /obj/bankai1
		   usr.overlays += /obj/bankai2
	    usr.overlays += /obj/bankai3
	    usr.overlays += /obj/bankai4
	    usr.overlays += /obj/bankai5
	    usr.overlays += /obj/bankai6
	    usr.frozen = 1
	    usr.dir = SOUTH
	    spawn(25)
	     usr.frozen = 0
	     usr.overlays -= /obj/bankai1
	     usr.overlays -= /obj/bankai2
	     usr.overlays -= /obj/bankai3
	     usr.overlays -= /obj/bankai4
	     usr.overlays -= /obj/bankai5
	     usr.overlays -= /obj/bankai6
		   if(usr.stype == "Ichimaru")
		    view(8) << "<b>[usr]: Bankai! [usr.swordname]!"
		   if(usr.stype == "Ichigo")
		    view(8) << "<b>[usr]: Bankai! Tensa [usr.swordname]!"
		    usr.overlays -= 'ichigoshikai(2).dmi'
		    usr.overlays -= 'ichigoshikai(2).dmi'
		    usr.overlays -= 'ichigoshikai(2).dmi'
		    usr.overlays += 'new ichibankai(1)(1).dmi'
		    usr.overlays += 'ichigobankai.dmi'
		    usr.attack = usr.mattack * 2.25
		    usr.rundelay = 0
		   if(usr.stype == "Risa")
		    view(8) << "<b>[usr]: Bankai! Tensa [usr.swordname]!"
		    usr.overlays -= 'pinkzangetsu.dmi'
		    usr.overlays -= 'pinkzangetsu.dmi'
		    usr.overlays -= 'pinkzangetsu.dmi'
		    usr.overlays += 'Risabankai.dmi'
		    usr.overlays += 'Risabankai2.dmi'
		    usr.attack *= 4
		    usr.defence *= 4
		    usr.rundelay = 0
		   if(usr.stype == "Inner")
		    view(8) << "<b>[usr]: Bankai! Tensa [usr.swordname]!"
		    usr.overlays -= 'innershikai.dmi'
		    usr.overlays -= 'innershikai.dmi'
		    usr.overlays -= 'innershikai.dmi'
		    usr.overlays += 'innerbankaisuit.dmi'
		    usr.overlays += 'innerbankai.dmi'
		    usr.attack = usr.mattack * 1.75
		    usr.rundelay = 0
		   if(usr.stype == "Speacial")
		    view(8) << "<b>[usr]: Bankai! Killer [usr.swordname]!"
		    usr.overlays -= 'ejshikai.dmi'
		    usr.overlays -= 'ejshikai.dmi'
		    usr.overlays -= 'ejshikai.dmi'
		    usr.overlays += 'ejbankai.dmi'
		    usr.attack = usr.mattack * 1.25
		    usr.rundelay = 0
		   if(usr.stype == "Zaraki")
		    usr.underlays = 0
		    usr.underlays += 'zarakiaura.dmi'
      usr.underlays += /obj/aura1
      usr.underlays += /obj/aura2
      usr.underlays += /obj/aura3
      usr.underlays += /obj/aura4
      usr.underlays += /obj/aura5
      usr.underlays += /obj/aura6
      usr.underlays += /obj/aura7
      usr.underlays += /obj/aura8
		    usr.attack = usr.mattack * 3
		    usr.defence = usr.mdefence * 3
		    usr.rundelay = 3
		    for(var/mob/M in oview(6))
	 	    step_away(M,usr,7)
	 	    spawn(1)
	 	     M.moving = 0
	 	     step_away(M,usr,7)
	 	     spawn(1)
	 	      M.moving = 0
	 	      step_away(M,usr,7)
	 	   if(usr.stype == "Tousen")
	 	    for(var/mob/M in view(8))
	 	     M.sight = BLIND
	 	     spawn(100)
	 	      M.sight &= ~BLIND
	 	   if(usr.stype == "Hisagi")
	 	    usr.overlays -= 'sword.dmi'
	 	    usr.overlays -= 'sword.dmi'
	 	    usr.overlays += 'hisagibankai.dmi'
	 	    usr.attack = usr.attack * 2
	 	    usr.defence =usr.defence * 2
		   if(usr.stype == "Rukia")
		    view(8) << "<b>[usr]: Bankai! [usr.swordname]! Shirafune!"
		    usr.attack = usr.mattack * 1.5
		    usr.overlays -= 'rukiashikai.dmi'
		    usr.overlays += 'rukiabankai.dmi'
		    usr.verbs += new /mob/rukia/verb/shoot()
		   if(usr.stype == "Byakuya")
		    usr.controlbug = 1
		    for(var/mob/zabimaru/M in world)
 		    if(M.owner == usr)
 		     del M
	 	 	 view(8) << "<b>[usr]: Bankai! [usr.swordcall], [usr.swordname] Kageyochi!"
	 	 	 for(var/mob/pedals/M in world)
		     if(M.owner == usr)
		      del M
	  	  var/Q = new/obj/scatterbankai2(locate(usr.x+2,usr.y,usr.z))
	  	  var/W = new/obj/scatterbankai2(locate(usr.x+2,usr.y+1,usr.z))
	  	  var/E = new/obj/scatterbankai2(locate(usr.x+2,usr.y+2,usr.z))
	  	  var/R = new/obj/scatterbankai2(locate(usr.x+2,usr.y-1,usr.z))
	  	  var/T = new/obj/scatterbankai(locate(usr.x+2,usr.y-2,usr.z))
	  	  var/S = new/obj/scatterbankai2(locate(usr.x-2,usr.y+2,usr.z))
	  	  var/D = new/obj/scatterbankai(locate(usr.x-2,usr.y+1,usr.z))
	  	  var/F = new/obj/scatterbankai2(locate(usr.x-2,usr.y-1,usr.z))
	  	  var/G = new/obj/scatterbankai(locate(usr.x-2,usr.y-2,usr.z))
	  	  var/H = new/obj/scatterbankai2(locate(usr.x-2,usr.y,usr.z))
	  	  Q:owner = usr
	  	  W:owner = usr
	  	  E:owner = usr
	  	  R:owner = usr
	  	  T:owner = usr
	  	  S:owner = usr
	  	  D:owner = usr
	  	  F:owner = usr
	  	  G:owner = usr
	  	  H:owner = usr
	  	  sleep(15)
	  	  if(usr.inbankai)
	  	   usr.verbs += new /mob/byaku/verb/Scene_of_Massacre()
		   if(usr.stype == "Renji")
		    usr.renjishikai = 0
		    usr.overlays += 'sword.dmi'
  	   usr.overlays -= 'renjishikai.dmi'
		    view(8) << "<b>[usr]: Bankai! Hihiou [usr.swordname]!"
		    usr.firing = 1
 		   usr.renjibankai = 1
 		   usr.renjishikai = 0
 		   usr.zabitimes = 0
 		   var/mob/zabimaru/K = new/mob/zabimaru(usr.loc)
 		   K.name = usr.swordname
 		   usr.verbs += /mob/renji/verb/Higa_Zekkou
 		   K.owner = usr
 		   K.attack = usr.attack
 		  if(usr.stype == "Mayuri")
		    usr.ikkakushikai = 0
  	   usr.overlays -= 'mayurishikai.dmi'
		    view(8) << "<b>[usr]: Bankai! Konjiki [usr.swordname]!"
 		   usr.overlays += /obj/mayuri1
		    usr.overlays += /obj/mayuri2
	     usr.overlays += /obj/mayuri3
	     usr.overlays += /obj/mayuri4
	     usr.overlays += /obj/mayuri5
	     usr.underlays += /obj/mayuri6
	     usr.rundelay = 0
 		  if(usr.stype == "Ikkaku")
		    usr.ikkakushikai = 0
  	   usr.overlays -= 'ikkakushikai.dmi'
		    view(8) << "<b>[usr]: Bankai! Ryuumon [usr.swordname]!"
		    usr.firing = 1
 		   usr.overlays += /obj/ikkaku1
		    usr.overlays += /obj/ikkaku2
	     usr.overlays += /obj/ikkaku3
	     usr.overlays += /obj/ikkaku4
	     usr.overlays += /obj/ikkaku5
	     usr.overlays += /obj/ikkaku6
	     usr.overlays += /obj/ikkaku7
	     usr.overlays += /obj/ikkaku8
	     usr.overlays += /obj/ikkaku9
	     usr.ikkakubankai = 1
	     usr.rundelay = 2
 		   usr.attack = usr.mattack * 3.5
 		  if(usr.stype == "Hitsugaya")
 		   view(8) << "<b>[usr]: Bankai! Daiguren [usr.swordname]!"
 		   usr.overlays += 'hitsugayabankai.dmi'
      usr.overlays += /obj/wing7
      usr.overlays += /obj/wing8
      usr.attack = usr.mattack * 1.4
      usr.hitsugayabankai = 1
		 else
	   usr.inbankai = 0
	   usr.overlays -= 'ichigobankai.dmi'
	   usr.overlays += 'sword.dmi'
	   for(var/mob/pedals/M in world)
		   if(M.owner == usr)
		    del M
		  usr.controlbug = 0
		  usr.firing = 0
 		 usr.zabitimes = 0
 		 usr.hitsugayabankai = 0
 		 usr.ikkakubankai = 0
 		 usr.overlays -= 'hitsugayabankai.dmi'
    usr.overlays -= /obj/wing7
    usr.overlays -= /obj/wing8
    usr.verbs -= /mob/renji/verb/Higa_Zekkou
    usr.attack = usr.mattack
    usr.verbs -= /mob/hitsu/verb/shoot
    usr.verbs -= /mob/rukia/verb/shoot
  	 usr.renjibankai = 0
  	 usr.rundelay = 2
  	 usr.overlays -= /obj/ikkaku1
	   usr.overlays -= /obj/ikkaku2
	   for(var/obj/byakublade/M in world)
	    if(M.owner == usr)
	     del M
	   usr.senkei = 0
	   usr.overlays -= 'byakuyabankaisword.dmi'
	   usr.overlays -= 'byakuyabankaisword.dmi'
	   usr.overlays -= 'byakuyabankaisword.dmi'
	   usr.verbs -= /mob/byaku/verb/Scene_of_Massacre
	   usr.defence = usr.mdefence
    usr.overlays -= /obj/ikkaku3
    usr.overlays -= /obj/ikkaku4
  	 usr.overlays -= /obj/mayuri1
	   usr.overlays -= /obj/mayuri2
    usr.overlays -= /obj/mayuri3
    usr.overlays -= /obj/mayuri4
    usr.overlays -= /obj/mayuri5
    usr.underlays -= /obj/mayuri6
    usr.overlays -= 'new ichibankai(1)(1).dmi'
    usr.overlays -= 'rukiashikai.dmi'
    usr.overlays -= 'renjishikai.dmi'
    usr.overlays -= 'zarakishikai.dmi'
    usr.overlays -= 'renjishikai.dmi'
    usr.overlays -= 'ikkakushikai.dmi'
    usr.overlays -= 'ikkakushikai.dmi'
    usr.overlays -= 'ikkakushikai.dmi'
    usr.overlays -= 'renjishikai.dmi'
    usr.overlays -= 'rukiabankai.dmi'
    usr.overlays -= /obj/ikkaku5
    usr.overlays -= 'innershikai.dmi'
    usr.overlays -= 'innershikai.dmi'
    usr.overlays -= 'Risabankai.dmi'
    usr.overlays -= 'Risabankai2.dmi'
    usr.overlays -= 'innershikai.dmi'
    usr.overlays -= 'innerbankaisuit.dmi'
    usr.overlays -= 'innerbankai.dmi'
    usr.overlays -= /obj/ikkaku6
    usr.overlays -= /obj/ikkaku7
    walk(usr,0)
    usr.overlays -= /obj/ikkaku8
    usr.overlays -= /obj/ikkaku9
    usr.overlays -= 'zarakishikai.dmi'
    usr.overlays -= 'byakuyashikaisword.dmi'
    usr.overlays -= 'hisagibankai.dmi'
    usr.overlays -= 'hisagishikai.dmi'
    usr.verbs -= /mob/Hisagi/verb/Needle
    usr.underlays = 0
    if(usr.stype == "Ichigo")
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays += 'ichigoshikai(2).dmi'
     usr.inshikai = 1
    if(usr.stype == "Risa")
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'ichigoshikai(2).dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays += 'pinkzangetsu.dmi'
     usr.inshikai = 1
    if(usr.stype == "Inner")
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays -= 'sword.dmi'
     usr.overlays += 'innershikai.dmi'
     usr.inshikai = 1
 		 for(var/mob/zabimaru/M in world)
 		  if(M.owner == usr)
 		   del M
obj
 senbonscatter
  icon = 'senbonscatter.dmi'
  layer = 5345
  New()
   spawn(8)
   del src
obj
 maura1
  icon = 'bountometal.dmi'
  icon_state = "bottom left"
  pixel_x = -32
 maura2
  icon = 'bountometal.dmi'
  icon_state = "middle"
  pixel_y = 32
 maura3
  icon = 'bountometal.dmi'
  icon_state = "bottom right"
  pixel_x = 32
 maura4
  icon = 'bountometal.dmi'
  icon_state = "middle left"
  pixel_x = -32
  pixel_y = 32
 maura5
  icon = 'bountometal.dmi'
  icon_state = "middle right"
  pixel_x = 32
  pixel_y = 32
 maura6
  icon = 'bountometal.dmi'
  icon_state = "top left"
  pixel_y = 64
  pixel_x = -32
 maura7
  icon = 'bountometal.dmi'
  icon_state = "top"
  pixel_y = 64
 maura8
  icon = 'bountometal.dmi'
  icon_state = "top right"
  pixel_y = 64
  pixel_x = 32
obj
 faura1
  icon = 'bountofire.dmi'
  icon_state = "bottom left"
  pixel_x = -32
 faura2
  icon = 'bountofire.dmi'
  icon_state = "middle"
  pixel_y = 32
 faura3
  icon = 'bountofire.dmi'
  icon_state = "bottom right"
  pixel_x = 32
 faura4
  icon = 'bountofire.dmi'
  icon_state = "middle left"
  pixel_x = -32
  pixel_y = 32
 faura5
  icon = 'bountofire.dmi'
  icon_state = "middle right"
  pixel_x = 32
  pixel_y = 32
 faura6
  icon = 'bountofire.dmi'
  icon_state = "top left"
  pixel_y = 64
  pixel_x = -32
 faura7
  icon = 'bountofire.dmi'
  icon_state = "top"
  pixel_y = 64
 faura8
  icon = 'bountofire.dmi'
  icon_state = "top right"
  pixel_y = 64
  pixel_x = 32
obj
 mayuri1
  icon_state = "3,1"
  icon = 'mayuribankai.dmi'
  pixel_x=32
  layer = 111
 mayuri2
  icon_state = "1,1"
  icon = 'mayuribankai.dmi'
  pixel_x=-32
  layer = 111
 mayuri3
  icon_state = "3,2"
  icon = 'mayuribankai.dmi'
  pixel_x=32
  pixel_y=32
  layer = 111
 mayuri4
  icon_state = "1,2"
  icon = 'mayuribankai.dmi'
  pixel_x=-32
  pixel_y=32
  layer = 111
 mayuri5
  icon_state = "2,2"
  icon = 'mayuribankai.dmi'
  pixel_y=32
  layer = 111
 mayuri6
  icon_state = "2,1"
  layer = -100
  icon = 'mayuribankai.dmi'
 ikkaku1
  icon_state = "3,1"
  icon = 'ikkakubankai.dmi'
  pixel_x=32
  layer = 111
 ikkaku2
  icon_state = "1,1"
  icon = 'ikkakubankai.dmi'
  pixel_x=-32
  layer = 111
 ikkaku3
  icon_state = "3,2"
  icon = 'ikkakubankai.dmi'
  pixel_x=32
  pixel_y=32
  layer = 111
 ikkaku4
  icon_state = "1,2"
  icon = 'ikkakubankai.dmi'
  pixel_x=-32
  pixel_y=32
  layer = 111
 ikkaku5
  icon_state = "2,2"
  icon = 'ikkakubankai.dmi'
  pixel_y=32
  layer = 111
 ikkaku6
  icon_state = "2,1"
  layer = 111
  icon = 'ikkakubankai.dmi'
 ikkaku7
  icon_state = "1,0"
  icon = 'ikkakubankai.dmi'
  pixel_x=-32
  pixel_y=-32
  layer = 111
 ikkaku8
  icon_state = "2,0"
  icon = 'ikkakubankai.dmi'
  pixel_y=-32
  layer = 111
 ikkaku9
  icon_state = "3,0"
  pixel_y=-32
  pixel_x=032
  layer = 111
  icon = 'ikkakubankai.dmi'
obj
 bankai1
  icon_state = "3,1"
  icon = 'bankai.dmi'
  pixel_x=32
  layer = 111
 bankai2
  icon_state = "1,1"
  icon = 'bankai.dmi'
  pixel_x=-32
  layer = 111
obj
 bankai3
  icon_state = "3,2"
  icon = 'bankai.dmi'
  pixel_x=32
  pixel_y=32
  layer = 111
 bankai4
  icon_state = "1,2"
  icon = 'bankai.dmi'
  pixel_x=-32
  pixel_y=32
  layer = 111
 bankai5
  icon_state = "2,2"
  icon = 'bankai.dmi'
  pixel_y=32
  layer = 111
 bankai6
  icon_state = "2,1"
  layer = 111
  icon = 'bankai.dmi'

obj
 bar1
		name = ""
		icon = 'bars.dmi'
		screen_loc = "1,1"
		icon_state = "0"
		layer = MOB_LAYER+99
obj
 bar2
		name = ""
		icon = 'bars.dmi'
		screen_loc = "2,1"
		icon_state = "1"
		layer = MOB_LAYER+99
obj
 bar3
		name = ""
		icon = 'bars.dmi'
		screen_loc = "3,1"
		icon_state = "1"
		layer = MOB_LAYER+99
obj
 bar4
		name = ""
		icon = 'bars.dmi'
		screen_loc = "4,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar5
		name = ""
		icon = 'bars.dmi'
		screen_loc = "5,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar6
		name = ""
		icon = 'bars.dmi'
		screen_loc = "6,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar7
		name = ""
		icon = 'bars.dmi'
		screen_loc = "7,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar8
		name = ""
		icon = 'bars.dmi'
		screen_loc = "8,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar9
		name = ""
		icon = 'bars.dmi'
		screen_loc = "9,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar10
		name = ""
		icon = 'bars.dmi'
		screen_loc = "10,1"
		icon_state = "3"
		layer = MOB_LAYER+100
obj
 bar11
		name = ""
		icon = 'bars.dmi'
		screen_loc = "11,1"
		icon_state = "3"
		layer = MOB_LAYER+99
obj
 bar12
		name = ""
		icon = 'bars.dmi'
		screen_loc = "12,1"
		icon_state = "12"
		layer = MOB_LAYER+99
obj
 bar13
		name = ""
		icon = 'bars.dmi'
		screen_loc = "13,1"
		icon_state = "13"
		layer = MOB_LAYER+99
obj
 GM1
  icon = 'GM_Trans.dmi'
  pixel_x = -32
obj
 GM2
  icon = 'GM_Trans.dmi'
  pixel_x = 32
obj
 wing7
  icon = 'hitsugayabankai.dmi'
  icon_state = "1"
  pixel_x= -32
 wing8
  icon = 'hitsugayabankai.dmi'
  icon_state = "2"
  pixel_x = 32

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




obj
 rocks1
  icon = 'shinirelease.dmi'
  icon_state = "1"
  pixel_x= -32
 rocks2
  icon = 'shinirelease.dmi'
  icon_state = "2"
  pixel_x = 32
