
obj/Training
	QuicyTargetTraining
	 name = "Reiatsu Transmitter"
		icon='training Icons.dmi'
		icon_state="quincy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 500)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("punch",src)
				 usr.exp += 1000000000000000000000000000
				 usr.levelup()
				 usr.rank()
				 usr.exp += 1000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(100,500)
				 usr.reiatsu += rand(100,500)
				 usr.attack = usr.mattack
				 usr.mattack += rand(100,1000)
				 usr.mhealth += rand(100,600)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(100,550)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0


	Defence_Machine
		icon='training Icons.dmi'
		icon_state="ready"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.dir != NORTH)
				 usr << "<b>You have to face it first!"
				 return
				if(usr.fatigue >= 500)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("readypunch",src)
				 usr.levelup()
				 usr.rank()
				 usr.exp += 1000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,2000)
				 usr.reiatsu += rand(500,2000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,750)
				 usr.mhealth += rand(500,750)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(100,1000)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0
	Dummy
		icon='training Icons.dmi'
		icon_state="Dummy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 500)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("punch",src)
				 usr.exp += 1000000000000000000000000000
				 usr.levelup()
				 usr.rank()
				 usr.exp += 1000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(100,500)
				 usr.reiatsu += rand(100,500)
				 usr.attack = usr.mattack
				 usr.mattack += rand(100,1000)
				 usr.mhealth += rand(100,600)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(100,550)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0
obj/Owner_Training
	QuicyTargetTraining
	 name = "Reiatsu Transmitter"
		icon='training Icons.dmi'
		icon_state="quincy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 999)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
			 if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("transmit",src)
				 usr.levelup()
				 usr.rank()
				 usr.exp += 10000000000000000000000000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,15000)
				 usr.reiatsu += rand(500,15000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,15000)
				 usr.mhealth += rand(500,15000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(500,15000)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0



	Defence_Machine
		icon='training Icons.dmi'
		icon_state="ready"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.dir != NORTH)
				 usr << "<b>You have to face it first!"
				 return
				if(usr.fatigue >= 1)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("readypunch",src)
				 usr.levelup()
				 usr.rank()
				 usr.exp += 100000000000000000000000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,1500)
				 usr.reiatsu += rand(500,1500)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,1500)
				 usr.mhealth += rand(500,1500)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(500,1500)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0
	Dummy
		icon='training Icons.dmi'
		icon_state="Dummy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 1)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("punch",src)
				 usr.exp += 100000000000000000000000000000000000000000000000
				 usr.levelup()
				 usr.rank()
				 usr.exp += 100000000000000000000000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,1500)
				 usr.reiatsu += rand(500,1500)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,1500)
				 usr.mhealth += rand(500,1500)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(500,1500)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0
obj/GM_Training
	QuicyTargetTraining
	 name = "Reiatsu Transmitter"
		icon='training Icons.dmi'
		icon_state="quincy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 9)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
			 if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("transmit",src)
				 usr.exp += 100000000000000000000000
				 usr.levelup()
				 usr.rank()
				 usr.exp += 100000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,1000)
				 usr.reiatsu += rand(500,1000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,1000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(500,1000)
				 usr.health = usr.mhealth
				 usr.mhealth += rand(500,1000)
				 sleep(0)
				 if(usr)
				  usr.firing = 0
	Defence_Machine
		icon='training Icons.dmi'
		icon_state="ready"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.dir != NORTH)
				 usr << "<b>You have to face it first!"
				 return
				if(usr.fatigue >= 99)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("readypunch",src)
				 usr.exp += 10000000000000000000000
				 usr.levelup()
				 usr.rank()
				 usr.exp += 10000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,1000)
				 usr.reiatsu += rand(500,1000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,1000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(500,1000)
				 usr.health = usr.mhealth
				 usr.mhealth += rand(500,1000)
				 sleep(0)
				 if(usr)
				  usr.firing = 0
	Dummy
		icon='training Icons.dmi'
		icon_state="Dummy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 99)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("punch",src)
				 usr.exp += 10000000000000000000000
				 usr.levelup()
				 usr.rank()
				 usr.exp += 10000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(500,1000)
				 usr.reiatsu += rand(500,1000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(500,1000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(500,1000)
				 usr.health = usr.mhealth
				 usr.mhealth += rand(500,1000)
				 sleep(0)
				 if(usr)
				  usr.firing = 0
mob
 vaizard
  verb
   mask()
    set name = "Hollow Mask"
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
		  if(usr.frozen)
		   return
		  if(usr.resting)
		   return
    if(!usr.maskon)
     usr.maskon = 1
     usr.dir = SOUTH
     usr.frozen = 1
     new/obj/vaion(usr.loc)
     sleep(7)
     usr.frozen = 0
     if(usr.vaizardmask == "Ichigo")
     	usr.overlays += 'vaizard.dmi'
     if(usr.vaizardmask == "Shinji")
     	usr.overlays += 'vaizard3.dmi'
     if(usr.vaizardmask == "Hiyori")
     	usr.overlays += 'vaizard2.dmi'
     if(usr.vaizardmask == "1")
     	usr.overlays += 'vaizard4.dmi'
     if(usr.vaizardmask == "2")
     	usr.overlays += 'vaizard5.dmi'
     usr.attack += 999999
     usr.defence += 999999
     goto ger
     ger
      sleep(usr.masktime * 10)
      if(usr)
       usr.random = rand(1,3)
       if(usr.random == 1)
        usr.masktime += 1
       usr.overlays -= 'vaizard.dmi'
       usr.overlays -= 'vaizard.dmi'
       usr.overlays -= 'vaizard2.dmi'
       usr.overlays -= 'vaizard2.dmi'
       usr.overlays -= 'vaizard3.dmi'
       usr.overlays -= 'vaizard3.dmi'
       usr.overlays -= 'vaizard4.dmi'
       usr.overlays -= 'vaizard4.dmi'
       usr.overlays -= 'vaizard5.dmi'
       usr.overlays -= 'vaizard5.dmi'
       usr.attack = usr.mattack
       usr.defence = usr.mdefence
       if(usr)
        sleep(5)
        usr.maskon = 0

/*mob
 var
  releasetime = 10

mob
 shinigamis
  verb
   captain()
    set name = "Release Limit"
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
		  if(usr.frozen)
		   return
		  if(usr.resting)
		   return
    if(!usr.maskon)
     usr.maskon = 1
     usr.dir = SOUTH
     usr.frozen = 1
     new/obj/captain2(usr.loc)
     sleep(17)
     usr.frozen = 0
     if(usr.status == "Captain")
     	usr.underlays += 'captainrelease.dmi'
     if(usr.status == "Lieutenant")
     	usr.underlays += 'captainrelease.dmi'
     usr.attack *= 3.0
     usr.defence *= 3.0
     goto ger
     ger
      sleep(usr.captaintime * 30)
      if(usr)
       usr.random = rand(1,3)
       if(usr.random == 1)
        usr.captain += 1
       usr.underlays -= 'captainrelease.dmi'
       usr.underlays -= 'captainrelease.dmi'
       usr.attack = usr.mattack
       usr.defence = usr.mdefence
       if(usr)
        sleep(5)
        usr.maskon = 0

obj
 captain2
  icon = 'captainrelease2.dmi'
  layer = 123
  zer = 1
  New()
   spawn(17)
   del src
mob
 var
  captaintime = 3*/







obj
 vaion
  icon = 'vaizardon.dmi'
  layer = 124
  zer = 1
  New()
   spawn(7)
   del src
mob
 var
  masktime = 100
mob
 chad
  verb
   Power_Blast()
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
    if(!usr.firing)
     usr.firing = 1
     if(usr.dir == NORTH)
		 			var/obj/power1/A = new /obj/power1/
		 			var/obj/power2/B = new /obj/power2/
		 			var/obj/power3/C = new /obj/power3/
		 			B.loc = locate(usr.x, usr.y-1, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x, usr.y-2, usr.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(usr.dir == SOUTH)
			 		var/obj/power1/A = new /obj/power1/
		 			var/obj/power2/B = new /obj/power2/
		 			var/obj/power3/C = new /obj/power3/
			 		B.loc = locate(usr.x, usr.y+1, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x, usr.y+2, usr.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(usr.dir == WEST)
			 		var/obj/power1/A = new /obj/power1/
		 			var/obj/power2/B = new /obj/power2/
		 			var/obj/power3/C = new /obj/power3/
			 		B.loc = locate(usr.x+1, usr.y, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x+2, usr.y, usr.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(usr.dir == EAST)
			 		var/obj/power1/A = new /obj/power1/
		 			var/obj/power2/B = new /obj/power2/
		 			var/obj/power3/C = new /obj/power3/
			 		B.loc = locate(usr.x-1, usr.y, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x-2, usr.y, usr.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 	sleep(50)
			 	usr.firing = 0
			//CHECK
	  La_Muerte()
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
    if(!usr.firing)
     usr.firing = 1
     if(usr.dir == NORTH)
		 			var/obj/bpower1/A = new /obj/bpower1/
		 			var/obj/bpower2/B = new /obj/bpower2/
		 			var/obj/bpower3/C = new /obj/bpower3/
		 			B.loc = locate(usr.x, usr.y-1, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x, usr.y-2, usr.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(usr.dir == SOUTH)
			 		var/obj/bpower1/A = new /obj/bpower1/
		 			var/obj/bpower2/B = new /obj/bpower2/
		 			var/obj/bpower3/C = new /obj/bpower3/
			 		B.loc = locate(usr.x, usr.y+1, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x, usr.y+2, usr.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(usr.dir == WEST)
			 		var/obj/bpower1/A = new /obj/bpower1/
		 			var/obj/bpower2/B = new /obj/bpower2/
		 			var/obj/bpower3/C = new /obj/bpower3/
			 		B.loc = locate(usr.x+1, usr.y, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x+2, usr.y, usr.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(usr.dir == EAST)
			 		var/obj/bpower1/A = new /obj/bpower1/
		 			var/obj/bpower2/B = new /obj/bpower2/
		 			var/obj/bpower3/C = new /obj/bpower3/
			 		B.loc = locate(usr.x-1, usr.y, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x-2, usr.y, usr.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 	if(!usr.devil)
			  	sleep(30)
			  	usr.firing = 0
			  else
			   sleep(7)
			   usr.firing = 0
	  Diablo_Besar()
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
    if(!usr.firing)
     usr.firing = 1
     if(usr.dir == NORTH)
		 			var/obj/bpower1/A = new /obj/diablo/
		 			var/obj/bpower2/B = new /obj/diablo2/
		 			var/obj/bpower3/C = new /obj/diablo3/
		 			B.loc = locate(usr.x, usr.y-1, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x, usr.y-2, usr.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(usr.dir == SOUTH)
			 		var/obj/bpower1/A = new /obj/diablo/
		 			var/obj/bpower2/B = new /obj/diablo2/
		 			var/obj/bpower3/C = new /obj/diablo3/
			 		B.loc = locate(usr.x, usr.y+1, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x, usr.y+2, usr.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(usr.dir == WEST)
			 		var/obj/bpower1/A = new /obj/diablo/
		 			var/obj/bpower2/B = new /obj/diablo2/
		 			var/obj/bpower3/C = new /obj/diablo3/
			 		B.loc = locate(usr.x+1, usr.y, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x+2, usr.y, usr.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(usr.dir == EAST)
			 		var/obj/bpower1/A = new /obj/diablo/
		 			var/obj/bpower2/B = new /obj/diablo2/
		 			var/obj/bpower3/C = new /obj/diablo3/
			 		B.loc = locate(usr.x-1, usr.y, usr.z)
			 		A.loc = locate(usr.x, usr.y, usr.z)
			 		C.loc = locate(usr.x-2, usr.y, usr.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = usr
			 		B.Gowner = usr
			 		C.Gowner = usr
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 	if(!usr.devil)
			  	sleep(30)
			  	usr.firing = 0
			  else
			   sleep(7)
			   usr.firing = 0
mob
 var
  tmp/devil = 0
mob
 chad
  verb
   El_Directo()
    set category = "Fighting"
    if(usr.safe)
		   usr << "<b>You are in safe zone!"
		   return
    if(!usr.firing)
     usr.firing = 1
		 		var/obj/directo/A = new /obj/directo/
			 	A.loc = locate(usr.x, usr.y, usr.z)
		 		A.Gowner = usr
		 		walk(A,usr.dir)
			 	sleep(120)
			 	usr.firing = 0




obj
 inoueshield
  icon = 'inoueshield.dmi'
  zer = 1
obj
 bloodshield
  icon = 'bloodmistshield.dmi'
  zer = 1
obj
 inoueheal
  icon = 'inoueheal.dmi'
  layer = 4000
  New()
   var/q = 0
   scab
    if(q > 13)
     del src
    q += 1
    for(var/mob/M in oview(src,0))
     M.health += M.mhealth / 10
     view(M,8) << "<b><font color = aqua>[M] got healed by Souten Kissun for [M.mhealth / 10] damage!"
     if(M.health >= M.mhealth)
      M.health = M.mhealth
    spawn(10)
     goto scab
mob
 inoue
  verb
   Santen_Kessun()
    set category = "Fighting"
    if(usr.inoueshield)
     usr.inoueshield = 0
     for(var/obj/inoueshield/M in world)
      if(M.owner == usr)
       del M
    else
     usr.inoueshield = 1
     view(8) << "<b>[usr]: Santen Kessun! I reject!"
     var/M = new/obj/inoueshield(usr.loc)
     M:owner = usr
     M:density = 0
     step(M,usr.dir)
     M:density = 1
mob
 urahara
  verb
   Blood_Mist()
    set name = "Blood Mist Shield"
    set category = "Fighting"
    if(usr.inoueshield)
     usr.inoueshield = 0
     for(var/obj/bloodshield/M in world)
      if(M.owner == usr)
       del M
    else
     usr.inoueshield = 1
     view(8) << "<b>[usr]: Blood Mist Shield!"
     var/M = new/obj/bloodshield(usr.loc)
     M:owner = usr
     M:density = 0
     step(M,usr.dir)
     M:density = 1
mob
 inoue
  verb
   Souten_Kissun()
    set category = "Fighting"
    if(usr.firing)
     return
    usr.firing = 1
    view(8) << "<b>[usr]: Souten Kissun! I reject!"
    new/obj/inoueheal(usr.loc)
    sleep(350)
    usr.firing = 0

obj/Training
	hollow_aura
	 name = "Reiatsu Transmitter"
		icon='training Icons.dmi'
		icon_state="quincy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 99)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
			 if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("transmit",src)
				 usr.levelup()
				 usr.rank()
				 usr.exp += 1000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(100,1000)
				 usr.reiatsu += rand(100,1000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(100,500)
				 usr.mhealth += rand(100,500)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(100,500)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0



	auraS
		icon='training Icons.dmi'
		icon_state="ready"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.dir != NORTH)
				 usr << "<b>You have to face it first!"
				 return
				if(usr.fatigue >= 99)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("readypunch",src)
				 usr.levelup()
				 usr.rank()
				 usr.exp += 1000000000000000000000000000
				 usr.rei = usr.mrei
				 usr.mrei += rand(100,500)
				 usr.reiatsu += rand(100,500)
				 usr.attack = usr.mattack
				 usr.mattack += rand(100,550)
				 usr.mhealth += rand(100,750)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(100,1000)
				 usr.health =usr.mhealth
				 sleep(3)
				 if(usr)
				  usr.firing = 0

obj/OWNER_Training
	QuicyTargetTraining
	 name = "Reiatsu Transmitter"
		icon='training Icons.dmi'
		icon_state="quincy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 9999999999999999999999999999999999)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
			 if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("transmit",src)
				 usr.exp += 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.rank()
				 usr.exp += 100000000000000000000000000000000000000000000000
				 usr.levelup()
				 usr.rei = usr.mrei
				 usr.mrei += rand(5000,10000)
				 usr.reiatsu += rand(5000,10000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(5000,10000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(5000,10000)
				 usr.health = usr.mhealth
				 usr.mhealth += rand(5000,10000)
				 usr.firing = 0
	Defence_Machine
		icon='training Icons.dmi'
		icon_state="ready"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.dir != NORTH)
				 usr << "<b>You have to face it first!"
				 return
				if(usr.fatigue >= 99999999999999)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("readypunch",src)
				 usr.exp += 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.exp += 99999999999
				 usr.levelup()
				 usr.rank()
				 usr.exp += 100000000000000000000000000000000000000000000000
				 usr.levelup()
				 usr.rei = usr.mrei
				 usr.mrei += rand(5000,10000)
				 usr.reiatsu += rand(5000,10000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(5000,10000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(5000,10000)
				 usr.health = usr.mhealth
				 usr.mhealth += rand(500,1000)
				 usr.firing = 0
	Dummy
		icon='training Icons.dmi'
		icon_state="Dummy"
		density = 1
		zer = 1
		verb
			Train()
				set category = "Training"
				set src in oview(1)
				if(usr.fatigue >= 9999)
				 usr << "<b>Your too tired to do this! Please rest!"
				 return
				if(!usr.firing)
				 usr.firing = 1
				 var/vars = rand(0,5) - round(usr.level / rand(20,30))
				 if(vars < 0)
				  vars = rand(0,1)
				 usr.fatigue += vars
				 flick("punch",src)
				 usr.exp += 99999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999999
				 usr.levelup()
				 usr.exp += 99999999999999999999999999999999
				 usr.levelup()
				 usr.exp += 99999999999999999999999999999999
				 usr.levelup()
				 usr.exp += 99999999999999999999999999999999
				 usr.levelup()
				 usr.exp += 99999999999999999999999999999999
				 usr.levelup()
				 usr.rank()
				 usr.exp += 1000000000000000000000000000000000000000000000000000000000000000000000000000
				 usr.levelup()
				 usr.rei = usr.mrei
				 usr.mrei += rand(5000,10000)
				 usr.reiatsu += rand(5000,10000)
				 usr.attack = usr.mattack
				 usr.mattack += rand(5000,10000)
				 usr.defence = usr.mdefence
				 usr.mdefence += rand(5000,10000)
				 usr.health = usr.mhealth
				 usr.mhealth += rand(5000,10000)
				 usr.firing = 0