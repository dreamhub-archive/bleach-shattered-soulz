mob/Shadow
 verb
  Death_Note()
   set category = "Fighting"
   var/ID=input("What do you wish to write in your Death Note?")as text
		 if(ID == "")
		  return
		 world<<"<b><font size=+2><font color = gray><font face=times new roman>Death Sentence:[usr] wrote [ID] on his Death Note!"
   for(var/mob/M in world)
    if(M.name == ID)
     spawn(10)
      M.health = 0
      M.safe = 0
      M.Death(usr)
mob
 verb
  Reiatsu_Pressure()
   set category = "Fighting"
   if(!usr.firing)
    if(usr.reiatsu < 2800)
     usr << "<b>Your reiatsu power is too low!"
     return
    if(usr.shaked == 1)
     return
    else
     usr.shaked = 1
     view(8) << "<b><font color = silver>[usr]: ..."
     for(var/mob/M in oview(8))
      if(M.shaking == 0)
       if(M.reiatsu * 2 < usr.reiatsu)
        Quake_Effect(M,duration=150,strength=2)
        M.shaking = 1
        M.rundelay += 3
        spawn(151)
        if(M)
         M.shaking = 0
         M.rundelay -= 3
     sleep(1200)
     usr.shaked = 0
mob
 var
  tmp/shaking = 0

mob/player/Human
	Realplayer = 1
mob/World_Map
	Urahara
	 name = "{NPC}Urahara Kisuke"
		icon='NPCs.dmi'
		icon_state="Urahara"
		npc = 1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(1)
				alert("[usr]-san! How's it going?")
				if(usr.vainot)
				 return
				if(usr.tested >= 1)
				 return
				if(usr.race == "Human")
				 if(usr.level >= 100)
				  switch(input("Do you want to train with me? [usr]-san? I chall give you training to be stronger amd have unique powers.", text) in list ("Yes","No"))
       if("Yes")
        switch(input("What type of training? Reiatsu type or Power type?", text) in list ("Power","Reiatsu"))
			      if("Power")
			       if(usr.talkrace)
			        return
			       usr.talkrace = 1
			       usr.race = "Sado"
			       usr.rank = "Weak Sado"
		        usr.gotarm = 1
		        usr.client.screen += new/obj/arm
		        world << "<b><font color = aqua>Race Info: [usr] is now a Sado!"
		        usr << "<b>Your health got boosted by 14000!"
         	usr.mhealth += 14000
         	usr << "<b>Your reiatsu got boosted by 20000!"
         	usr.mrei += 20000
         	usr << "<b>Your attack got boosted by 70000!"
         	usr.mattack += 70000
         	usr << "<b>Your defence got boosted by 70000!"
         	usr.mdefence += 70000
         	usr << "<b>Your reiatsu power got boosted by 30000!"
         	usr.reiatsu += 30000
         if("Reiatsu")
          if(usr.talkrace)
			        return
			       usr.talkrace = 1
			       usr.rank = "Weak Inoue"
          usr << "<b><font color = aqua>Race Info: [usr] is now a Inoue Type!"
		        usr << "<b>Your health got boosted by 14000!"
         	usr.mhealth += 14000
         	usr << "<b>Your reiatsu got boosted by 100000!"
         	usr.mrei += 100000
         	usr << "<b>Your attack got boosted by 3000!"
         	usr.mattack += 3000
       	  usr << "<b>Your defence got boosted by 30000!"
         	usr.mdefence += 3000
         	usr << "<b>Your reiatsu power got boosted by 30000!"
         	usr.reiatsu += 30000
         	usr.race = "Inoue"
         	usr.verbs += /mob/inoue/verb/Santen_Kessun
         	var/obj/InoueSuit/B = new/obj/InoueSuit
         	B.loc = usr
     else
				  usr << "<b>You are too weak to train with me to become a special human, please train some more."
				  return

mob
 var
  vainot = 0
  tested = 0
  tmp/vaicaught = 0

mob
 uraharachase
  name = "Urahara Kisuke"
  icon='urahara.dmi'
		npc = 1
		rundelay = 0
		New()
		 vafd
		  for(var/mob/M in oview(10))
		   step_away(src,M,10)
		  spawn(1)
		  goto vafd
		verb
		 Catch()
		  set src in oview(1)
		  usr.vaicaught = 1
		  usr << "<b>Urahara: You caught me! Well, time for the second part of the training."
		  sleep(40)
		  usr << "<b>[usr]: ARGHHHHHH!!!"
		  sleep(40)
		  usr << "<b>Urahara: Your chain of link is corroding! Defeat the hollow inside to control it!"
		  sleep(50)
		  usr.loc = locate(56,56,6)
		  var/mob/Z = new /mob/hitchigo/
		  Z.loc = locate(56,64,6)
		  usr.safe = 0
		  sleep(600)
		  for(var/mob/hitchigo/K in world)
		  	del(K)



mob
 verb
  Race_Say(msg as text)
			if(!usr.OOC)
				return
			if(!worldC)
				return
			if(filter_(msg,tags) == TRUE)
				usr.html()
				return
			if(filter_(msg,profane) == TRUE)
				usr.profane()
				return
			if(length(msg) >= 200)
	  	alert("<b>Your message is too long.")
	  	return
			else
				if(spamcheck == TRUE)
					usr << "<b>Please wait before talking again!"
					return
				else
					usr.spamcheck()
					for(var/mob/M in world)
					 if(M.race == usr.race)
			  		M << "<b><font size=+1><font color=green><font face=times new roman>[usr.race] Say: [usr]: [msg]"


mob/World_Map
	Doctor
	 name = "{NPC}Doctor"
		icon='NPCs.dmi'
		icon_state="Doctor"
		npc = 1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(2)
				alert("You feeling ok?")


mob
 Shinigami_Teacher
  icon = 'NPCs.dmi'
  name = "{NPC}Shinigami Teacher"
  icon_state = "Shinigami"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
				set src in oview(2)
				if(usr.race == "Human")
				 if(usr.level < 150)
				  usr << "<b>You are too weak to become a Shinigami, please train some more."
				  return
     switch(input("Do you want to become a powerful Shinigami?", text) in list ("Yes","No"))
			   if("Yes")
			    if(usr.talkrace)
			     return
			    usr.gotburial = 1
			    usr.talkrace = 1
			    usr.cankido = 1
			    world << "<b><font color = aqua>Race Info: [usr] is now a Shinigami!"
			    usr.race = "Shinigami"
      	usr << "<b>Your health got boosted by 500000!"
      	usr.mhealth += 500000
      	usr << "<b>Your reiatsu got boosted by 150000!"
      	usr.mrei += 150000
      	usr << "<b>Your attack got boosted by 80000!"
      	usr.mattack += 80000
      	usr << "<b>Your defence got boosted by 80000!"
      	usr.mdefence += 80000
      	usr << "<b>Your reiatsu power got boosted by 20000!"
      	usr.reiatsu += 20000
      	var/obj/sword/B = new/obj/sword
      	B.loc = usr
	     	var/obj/shini/C = new/obj/shini
	   	  C.loc = usr
	   	  usr.status = "Member"
	   	  switch(input("What squad do you want to be in?", text) in list ("One","Two","Three","Four","Five","Six","Seven","Eight","Nine","Ten","Eleven","Twelve","Thirteen"))
	   	   if("One")
	   	    usr.squad = "One"
	   	   if("Two")
	   	    usr.squad = "Two"
	   	   if("Three")
	   	    usr.squad = "Three"
	   	   if("Four")
	   	    usr.squad = "Four"
	   	   if("Five")
	   	    usr.squad = "Five"
	   	   if("Six")
	   	    usr.squad = "Six"
	   	   if("Seven")
	   	    usr.squad = "Seven"
	   	   if("Eight")
	   	    usr.squad = "Eight"
	   	   if("Nine")
	   	    usr.squad = "Nine"
	   	   if("Ten")
	   	    usr.squad = "Ten"
	   	   if("Eleven")
	   	    usr.squad = "Eleven"
	   	   if("Twelve")
	   	    usr.squad = "Twelve"
	   	   if("Thirteen")
	   	    usr.squad = "Thirteen"
	   	  switch(input("What type of fighting do you prefer?", text) in list ("Melee","Long Ranged","Controlling","Using Effects"))
	   	   if("Melee")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Freeze and Kill Your Opponents","Speed and Power","Pure Power","Pure Weapon Power","Blood Blasting","Light Sword","Double Swords","Flaming Blade"))
	         if("Pure Power")
	          usr.stype = "Zaraki"
	         if("Pure Weapon Power")
	          usr.stype = "Ikkaku"
	         if("Speed and Power")
	          usr.stype = "Ichigo"
	          B.icon = 'ichigoshikai.dmi'
	         if("Freeze and Kill Your Opponents")
	          usr.stype = "Hitsugaya"
	         if("Blood Blasting")
	          usr.stype = "Urahara"
	          usr.bantype = 1
	         if("Double Swords")
	          usr.stype = "Shonshui"
	          usr.bantype = 1
	         if("Flaming Blade")
	          usr.stype = "Yammamoto"
	          usr.bantype = 1
	         if("Light Sword")
	          usr.stype = "Ichinose"
	          usr.bantype = 1
	       if("Long Ranged")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Skewering Multiple Enemies","Ranged Reiatsu Blasts"))
          if("Skewering Multiple Enemies")
	          usr.stype = "Ichimaru"
	          usr.bantype = 1
	         if("Ranged Reiatsu Blasts")
	          usr.stype = "Hinamori"
	          usr.bantype = 1
        if("Controlling")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Series of Powerful Strikes","Ripping Your Opponent Apart","Slashing Your Foes With Small Blades"))
          if("Series of Powerful Strikes")
	          usr.stype = "Renji"
	         if("Slashing Your Foes With Small Blades")
	          usr.stype = "Jiroubou"
	          usr.bantype = 1
	         if("Ripping Your Opponent Apart")
	          usr.stype = "Byakuya"
        if("Using Effects")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Absorbing Your Enemie's Power","Screwing Your Opponents With Effects","Immobilizing The Enemy","Freezing your Opponent For an Long Time","Freeze and Blind Your Opponents"))
	         if("Screwing Your Opponents With Effects")
	          usr.stype = "Mayuri"
	         if("Immobilizing The Enemy")
	          usr.stype = "Kira"
	          usr.bantype = 1
	         if("Absorbing Your Enemie's Power")
	          usr.stype = "Yumichika"
	          usr.bantype = 1
	         if("Freezing your Opponent For an Long Time")
	          usr.stype = "Rukia"
	         if("Freeze and Blind Your Opponents")
	          usr.stype = "Tousen"
	   	  usr.skill()
mob
 Rantao
  icon = 'NPCs.dmi'
  name = "{NPC}Rantao"
  icon_state = "Rantao"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
				set src in oview(2)
				if(usr.race == "Human")
     switch(input("Do you want to become a Bounto young one? They have special effects no Shinigami, Quincy or Hollows have.", text) in list ("Yes","No"))
			   if("Yes")
			    if(usr.talkrace)
			     return
			    usr.talkrace = 1
			    usr.rank = "Bounto"

			    world << "<b><font color = aqua>Race Info: [usr] is now a Bounto!"
			    usr.race = "Bounto"
      	usr << "<b>Your health got boosted by 80000!"
      	usr.mhealth += 80000
      	usr << "<b>Your reiatsu got boosted by 15000!"
      	usr.mrei += 15000
      	usr << "<b>Your attack got boosted by 8000!"
      	usr.mattack += 8000
      	usr << "<b>Your defence got boosted by 8000!"
      	usr.mdefence += 8000
      	usr << "<b>Your reiatsu power got boosted by 8000!"
      	usr.reiatsu += 8000
      	var/obj/BountoSuit/C = new/obj/BountoSuit
      	C.loc = usr
	   	  switch(input("What do you want your doll element to be?)", text) in list ("Fire","Metal","Wind","Sword"))
	       if("Fire")
	        usr.stype = "Fire"
	       if("Wind")
	        usr.stype = "Wind"
	       if("Metal")
	        usr.stype = "Metal"
	       if("Sword")
	        usr.stype = "Sword"
	   	  usr.skill()
mob
 var
  talkrace = 0
mob
 Quincy_Veterian
  icon = 'NPCs.dmi'
  name = "{NPC}Quincy Veterian"
  icon_state = "Quincy"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
				set src in oview(2)
				if(usr.race == "Human")
				 if(usr.level < 150)
				  usr << "<b>You are too weak to become a Quincy, please train some more."
				  return
     switch(input("Young warrior. Do you believe that you can uphold the Quincy pride?", text) in list ("Yes","No"))
			   if("Yes")
			    if(usr.talkrace)
			     return
			    usr.talkrace = 1
			    usr.rank = "Quincy"
			    world << "<b><font color = aqua>Race Info: [usr] is now a Quincy!"
			    usr.race = "Quincy"
      	usr << "<b>Your health got boosted by 100000!"
      	usr.mhealth += 100000
      	usr << "<b>Your reiatsu got boosted by 60000!"
      	usr.mrei += 60000
      	usr << "<b>Your attack got boosted by 20000!"
      	usr.mattack += 20000
      	usr << "<b>Your defence got boosted by 20000!"
      	usr.mdefence += 20000
      	usr << "<b>Your reiatsu power got boosted by 100000!"
      	usr.reiatsu += 100000
      	usr.client.screen += new/obj/bow
		     var/obj/quincy/C = new/obj/quincy
		     C.loc = usr
		     usr.skill()
mob
 Merchant
  icon = 'NPCs.dmi'
  icon_state = "Clothing"
  name = "{NPC}Merchant"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
				set src in oview(2)
    switch(input("Yo sup, wanna buy some clothes?", text) in list ("Yes","No"))
			  if("Yes")
			   switch(input("What do you want to buy?", text) in list ("Shirt","Pant","Urahara Hat","Mayuri Mask","Cape","Scarf","Tousen Goggles","Urahara Clothing","Leather Jacket","Ninja Suit","Glasses","Sunglasses","Flower Cloak","School Uniform","Js","Fs","Shoes","Masked","SuitThree","SuitTwo","SuitOne"))
		     if("Shirt")
		      var/K = new/obj/clothshirt
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Scarf")
		      var/K = new/obj/Scarf
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Js")
		      var/K = new/obj/Js
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Fs")
		      var/K = new/obj/Fs
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Shoes")
		      var/K = new/obj/Shoes
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Pant")
		      var/K = new/obj/clothpant
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Cape")
		      var/K = new/obj/cape
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("SuitOne")
		      var/K = new/obj/SuitOne
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("SuitTwo")
		      var/K = new/obj/SuitTwo
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("SuitThree")
		      var/K = new/obj/SuitThree
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Masked")
		      var/K = new/obj/Masked
		      var/hairred = input("How much red do you want to put in it?") as num
		      var/hairblue = input("How much blue do you want to put in it?") as num
		      var/hairgreen = input("How much green do you want to put in it?") as num
		      K:icon += rgb(hairred,hairgreen,hairblue)
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("School Uniform")
		      var/K = new/obj/clothschooluniform
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Mayuri Mask")
		      var/K = new/obj/mayurimask
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Urahara Hat")
		      var/K = new/obj/clothuraharahat
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Urahara Clothing")
		      var/K = new/obj/uraharasuit
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Glasses")
		      var/K = new/obj/glasses
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Sunglasses")
		      var/K = new/obj/sunglasses
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Leather Jacket")
		      var/K = new/obj/leatherjacket
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Tousen Goggles")
		      var/K = new/obj/tousen
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Flower Cloak")
		      var/K = new/obj/flowercloak
		      K:loc = usr
		      usr << "<b>Have a nice day!"
		     if("Ninja Suit")
		      var/K = new/obj/ninja
		      K:loc = usr
		      usr << "<b>Have a nice day!"
mob
 Sousuke_Aizen
  icon = 'NPCs.dmi'
  icon_state = "Aizen"
  name = "{NPC}Sousuke Aizen"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
				set src in oview(2)
				if(usr.race == "Hollow")
	 			switch(input("Hollow...Do you want me to break the chains restraining you from your destiny? Do you wish to regain your consiousness? Become one of us...the Espada!", text) in list ("Yes","No"))
	 		  if("Yes")
	 		   if(usr.level >= 220)
        usr.overlays = 0
        usr.hollowtype = "arrancar"
        usr.icon = 'base.dmi'
        usr.rank = "Arrancar"
        if(src.key == "Cuongaz")
         usr.overlays -= 'arrancar.dmi'
         usr.overlays -= 'arrancar2.dmi'
         usr.overlays -= 'arrancar3.dmi'
         usr.overlays += 'arrancar4.dmi'
         usr.overlays -= 'arrancar6.dmi'
         usr.overlays -= 'arrancar7.dmi'
         usr.random = rand(1,2)
         if(usr.random == 1)
          usr.stype = "Arrancar"
         if(usr.random == 2)
          usr.stype = "Arrancar2"
         usr.mask="Nell"
         usr.ceroback = 1
        else
         src.random = rand(1,7)
         if(src.random == 1)
          usr.overlays += 'arrancar.dmi'
          usr.overlays -= 'arrancar2.dmi'
          usr.overlays -= 'arrancar3.dmi'
          usr.overlays -= 'arrancar4.dmi'
          usr.overlays -= 'arrancar6.dmi'
          usr.overlays -= 'arrancar7.dmi'
          usr.mask = "Grimmjow"
          usr.stype = "Grimmjow"
         if(src.random == 2)
          usr.overlays -= 'arrancar.dmi'
          usr.overlays += 'arrancar2.dmi'
          usr.overlays -= 'arrancar3.dmi'
          usr.overlays -= 'arrancar4.dmi'
          usr.overlays -= 'arrancar6.dmi'
          usr.overlays -= 'arrancar7.dmi'
          usr.mask = "Ulquiorra"
          usr.random = rand(1,2)
          if(usr.random == 1)
           usr.stype = "Arrancar"
          if(usr.random == 2)
           usr.stype = "Arrancar2"
         if(src.random == 3)
          usr.overlays -= 'arrancar.dmi'
          usr.overlays -= 'arrancar2.dmi'
          usr.overlays += 'arrancar3.dmi'
          usr.overlays -= 'arrancar4.dmi'
          usr.overlays -= 'arrancar6.dmi'
          usr.overlays -= 'arrancar7.dmi'
          if(usr.random == 1)
           usr.stype = "Arrancar"
          if(usr.random == 2)
           usr.stype = "Arrancar2"
          usr.mask = "Yammy"
         if(src.random == 4)
          usr.overlays -= 'arrancar.dmi'
          usr.overlays -= 'arrancar2.dmi'
          usr.overlays -= 'arrancar3.dmi'
          usr.overlays += 'arrancar4.dmi'
          usr.overlays -= 'arrancar6.dmi'
          usr.overlays -= 'arrancar7.dmi'
          if(usr.random == 1)
           usr.stype = "Arrancar"
          if(usr.random == 2)
           usr.stype = "Arrancar2"
          usr.mask="Nell"
          usr.ceroback = 1
         if(src.random == 5)
          usr.overlays -= 'arrancar.dmi'
          usr.overlays -= 'arrancar2.dmi'
          usr.overlays -= 'arrancar3.dmi'
          usr.overlays -= 'arrancar4.dmi'
          usr.overlays -= 'arrancar6.dmi'
          usr.overlays -= 'arrancar7.dmi'
          if(usr.random == 1)
           usr.stype = "Arrancar"
          if(usr.random == 2)
           usr.stype = "Arrancar2"
          usr.mask="Edorad"
         if(src.random == 6)
          usr.overlays -= 'arrancar.dmi'
          usr.overlays -= 'arrancar2.dmi'
          usr.overlays -= 'arrancar3.dmi'
          usr.overlays -= 'arrancar4.dmi'
          usr.overlays += 'arrancar6.dmi'
          usr.overlays -= 'arrancar7.dmi'
          if(usr.random == 1)
           usr.stype = "Arrancar"
          if(usr.random == 2)
           usr.stype = "Arrancar2"
          usr.mask="Baldie"
         if(src.random == 7)
          usr.overlays -= 'arrancar.dmi'
          usr.overlays -= 'arrancar2.dmi'
          usr.overlays -= 'arrancar3.dmi'
          usr.overlays -= 'arrancar4.dmi'
          usr.overlays -= 'arrancar6.dmi'
          usr.overlays += 'arrancar7.dmi'
          if(usr.random == 1)
           usr.stype = "Arrancar"
          if(usr.random == 2)
           usr.stype = "Arrancar2"
          usr.mask="Granz"
         usr.rundelay = 0
         usr.race = "Arrancar"
         usr << "<b>Your health got boosted by 250000!"
       	 usr.mhealth += 250000
       	 usr << "<b>Your reiatsu got boosted by 150000!"
       	 usr.mrei += 150000
       	 usr << "<b>Your attack got boosted by 70000!"
       	 usr.mattack += 70000
       	 usr << "<b>Your defence got boosted by 70000!"
       	 usr.mdefence += 70000
       	 usr << "<b>Your reiatsu power got boosted by 7000!"
       	 usr.reiatsu += 70000
       	 usr.verbs += /mob/Arrancar/verb/Bala
       	 var/obj/sword/B = new/obj/sword
         B.loc = usr
         usr.random=rand(1,3)
         if(usr.random==1)
          var/obj/arrancarsuit/A = new/obj/arrancarsuit
          A.loc=usr
         if(usr.random==2)
          var/obj/arrancarS2/A = new/obj/arrancarS2
          A.loc=usr
         if(usr.random==3)
          var/obj/arrancarS2/A = new/obj/arrancarS3
          A.loc=usr
         usr.rank()
         usr.skill()

mob
 Hair_Cutter
  icon = 'NPCs.dmi'
  icon_state = "Barber"
  name = "{NPC}Hair Cutter"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
    set src in oview(2)
    switch(input("Do you want a haircut?", text) in list ("Yes","No"))
     if("Yes")
      usr.overlays -= usr.hair
      usr.overlays -= usr.hair
      var/hairred = input("How much red do you want to put into your hair?") as num
	    	var/hairblue = input("How much blue do you want to put into your hair?") as num
	    	var/hairgreen = input("How much green do you want to put into your hair?") as num
 	    switch(input("What hair style would you like?", text) in list ("Kuchiki Byakuya","Hitsugaya Toushiro","Ichigo Kurosaki","Ichimaru Gin","Zaraki Kenpachi","Renji Abarai","Rukia Kuchiki","Soi Fon","Kira Azuru","Sado Yasutora","Ukitake Jushiro","Uryuu Ishida","Kariya","Nanao Ise","Sosuke Aizen","Urahara Kisuke","Nnoitora","Bald"))
	   		 if("Ichigo Kurosaki")
		     	var/hairover = 'hairichigo.dmi'
		   	 	hairover += rgb(hairred,hairgreen,hairblue)
		   	 	usr.hair = hairover
		   	 	usr.overlays += usr.hair
		   	 if("Soi Fon")
		    		var/hairover = 'hairsoifong.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	   		 if("Ichimaru Gin")
	   		 	var/hairover = 'hairichimaru.dmi'
	   		 	hairover += rgb(hairred,hairgreen,hairblue)
	   		 	usr.hair = hairover
		   	 	usr.overlays += usr.hair
		   	 if("Kira Azuru")
	   		 	var/hairover = 'hairkira.dmi'
	   		 	hairover += rgb(hairred,hairgreen,hairblue)
	   		 	usr.hair = hairover
		   	 	usr.overlays += usr.hair
		   	 if("Rukia Kuchiki")
		   	 	var/hairover = 'hairrukia.dmi'
		   	 	hairover += rgb(hairred,hairgreen,hairblue)
		   	 	usr.hair = hairover
		   	 	usr.overlays += usr.hair
		   	 if("Kuchiki Byakuya")
		   	 	var/hairover = 'hairbyakuya.dmi'
		   	 	hairover += rgb(hairred,hairgreen,hairblue)
		   	 	usr.hair = hairover
		   		 usr.overlays += usr.hair
		   	 if("Renji Abarai")
		   	 	var/hairover = 'hairrenji.dmi'
	   		 	hairover += rgb(hairred,hairgreen,hairblue)
	   			 usr.hair = hairover
			    	usr.overlays += usr.hair
		     if("Hitsugaya Toushiro")
	   		 	var/hairover = 'hairhitsugaya.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Ukitake Jushiro")
		   	 	var/hairover = 'hairukitake.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Uryuu Ishida")
		   	 	var/hairover = 'hairuryuu.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Sado Yasutora")
		   	 	var/hairover = 'hairsado.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Zaraki Kenpachi")
		   	 	var/hairover = 'hairzaraki.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Kariya")
		   	 	var/hairover = 'hairkariya.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Nanao Ise")
		   	 	var/hairover = 'hairnanao.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Sosuke Aizen")
		   	 	var/hairover = 'hairaizen.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Urahara Kisuke")
		   	 	var/hairover = 'hairurahara.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
	      if("Nniotora")
		   	 	var/hairover = 'hairnnoitora.dmi'
	      	hairover += rgb(hairred,hairgreen,hairblue)
	      	usr.hair = hairover
	      	usr.overlays += usr.hair
obj
 zabtrail
  icon = 'renjibankai.dmi'
  icon_state = "trail"
  zer = 1
mob
 renji
  verb
   Higa_Zekkou()
    set category = "Fighting"
    if(!usr.zell)
     usr.zell = 1
     view() << "<b>[usr]: Higa Zekkou!"
     for(var/mob/zabimaru/G in world)
      if(G.owner == usr)
       for(var/obj/zabtrail/M in world)
        if(M.owner == G)
         M.icon = 'renjibankaimove.dmi'
         for(var/mob/F in M.loc)
          if(F != usr)
           if(F.enemy)
		       	  usr.hollowprotection = 0
           F.health -= usr.attack * 1.5
		 	      	view(usr,8) << "<b><font color = red>[usr] hit [F] with his Higa Zekkou for [src.attack * 1.5] damage!"
		 	      	F.Death(usr)
		 	     spawn(30)
		 	     if(M)
		 	      M.icon = 'renjibankai.dmi'
		 	 sleep(60)
		 	 usr.zell = 0


mob
 var
  tmp/zell = 0
mob
 zabimaru
  icon = 'renjibankai.dmi'
  density = 1
  zab = 1
  rundelay = 0
  layer = 50
  Bump(atom/M)
   if(istype(M,/obj/zabtrail/))
    src.loc = M.loc
  Bump(mob/D)
	  ..()
	  var/mob/M = D
		 if(istype(M,/mob/))
		 	if(M&&M == owner)
		 		return
		 	else
		 		src.loc = M.loc
		 		M.health -= src.attack * 1.5
		 		view(src,8) << "<b><font color = red>[src.owner] hit [M] with his [src] for [src.attack * 1.5] damage!"
		 		M.Death(src.owner)
		 		var/mob/O = src.owner
		 		if(M.enemy)
		 	  O.hollowprotection = 0
		 		O.banmastery(15)
		Del()
		 for(var/obj/zabtrail/M in world)
		  if(M.owner == src)
		   del M
		 ..()
		Move()
		 ..()
		 var/obj/zabtrail/M = new/obj/zabtrail
		 if(src.dir == NORTH)
    M.loc = locate(src.x,src.y-1,src.z)
    M.dir = NORTH
    if(src.olddir == WEST)
     M.dir = NORTHWEST
    if(src.olddir == EAST)
     M.dir = SOUTHWEST
   if(src.dir == SOUTH)
    M.loc = locate(src.x,src.y+1,src.z)
    M.dir = SOUTH
    if(src.olddir == WEST)
     M.dir = NORTHEAST
    if(src.olddir == EAST)
     M.dir = SOUTHEAST
   if(src.dir == EAST)
    M.loc = locate(src.x-1,src.y,src.z)
    M.dir = EAST
    if(src.olddir == NORTH)
     M.dir = NORTHEAST
    if(src.olddir == SOUTH)
     M.dir = NORTHWEST
   if(src.dir == WEST)
    M.loc = locate(src.x+1,src.y,src.z)
    M.dir = WEST
    if(src.olddir == NORTH)
     M.dir = SOUTHEAST
    if(src.olddir == SOUTH)
     M.dir = SOUTHWEST
   M.owner = src
	 	src.olddir = src.dir

mob
 special
  verb
   Aura_On()
    if(!usr.aura)
     usr.underlays += 'zarakiaura.dmi'
     usr.underlays += /obj/aura1
     usr.underlays += /obj/aura2
     usr.underlays += /obj/aura3
     usr.underlays += /obj/aura4
     usr.underlays += /obj/aura5
     usr.underlays += /obj/aura6
     usr.underlays += /obj/aura7
     usr.underlays += /obj/aura8
     for(var/mob/M in oview(6))
 	    step_away(M,usr,7)
 	    spawn(1)
		     M.moving = 0
	      step_away(M,usr,7)
	 	    spawn(1)
	 	     M.moving = 0
	 	     step_away(M,usr,7)
     usr.aura = 1
    else
     usr.aura = 0
     usr.underlays -= 'zarakiaura.dmi'
     usr.underlays -= /obj/aura1
     usr.underlays -= /obj/aura2
     usr.underlays -= /obj/aura3
     usr.underlays -= /obj/aura4
     usr.underlays -= /obj/aura5
     usr.underlays -= /obj/aura6
     usr.underlays -= /obj/aura7
     usr.underlays -= /obj/aura8
obj
 aura1
  icon = 'zarakiaura.dmi'
  icon_state = "bottom left"
  pixel_x = -32
 aura2
  icon = 'zarakiaura.dmi'
  icon_state = "middle"
  pixel_y = 32
 aura3
  icon = 'zarakiaura.dmi'
  icon_state = "bottom right"
  pixel_x = 32
 aura4
  icon = 'zarakiaura.dmi'
  icon_state = "middle left"
  pixel_x = -32
  pixel_y = 32
 aura5
  icon = 'zarakiaura.dmi'
  icon_state = "middle right"
  pixel_x = 32
  pixel_y = 32
 aura6
  icon = 'zarakiaura.dmi'
  icon_state = "top left"
  pixel_y = 64
  pixel_x = -32
 aura7
  icon = 'zarakiaura.dmi'
  icon_state = "top"
  pixel_y = 64
 aura8
  icon = 'zarakiaura.dmi'
  icon_state = "top right"
  pixel_y = 64
  pixel_x = 32
 auratop
  icon = 'zarakiaura2.dmi'
  icon_state = "top"
  pixel_y = 32
mob
 var
  tmp/aura = 0

mob
	Shinji
		icon='NPCs.dmi'
		icon_state="Shinji"
		name="{NPC}Shinji Hirako"
		npc=1
		verb
			Talk()
				set category = "NPC's"
				set src in oview(1)
				alert("[usr]! How's it going?")
				if(usr.vainot)
					return
				if(usr.tested >= 1)
					return
				if(usr.level >= 225)
					switch(input("Do you want to train with me? [usr]? You will try to learn to control hollow powers.  You only have one chance.", text) in list ("Yes","No"))
						if("Yes")
							usr.loc = locate(56,56,6)
							var/mob/Z = new /mob/hitchigo/
							Z.loc = locate(56,64,6)
							usr.safe = 0
							sleep(600)
							for(var/mob/hitchigo/K in world)
								del(K)
						if("No")
							return
