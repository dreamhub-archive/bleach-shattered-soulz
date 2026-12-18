//CHECK
obj
 var
  tmp/notenemy = 0
mob
 shinigaminormal
  name = "{NPC}Shinigami"
  icon = 'shinigamis.dmi'
  icon_state = "normal"
  enemy = 1
  health = 15000
  attack = 1350
  defence = 1000
  reiatsu = 1500
  healthgain = 15
  reigain = 10
  strgain = 4
  defgain = 4
  reipgain = 3
  expgain = 380
  spawntime = 200
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0&&M.Gowner != src)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race != "Vaizard"||M.hollowprotection&&M.race != "Hollow"||M.hollowprotection&&M.race != "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,10)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(8) << "<b>[src]: Destruction Spell No.31! Shakkahou!"
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/shakkahou(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(8) << "<b>[src]: Destruction Spell No.31! Shakkahou!"
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/shakkahou(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(50)
         src.ceroc = 0
    spawn(3)
    goto serp
mob
 meno
  name = "{NPC}Menos Grande"
  icon = 'meno.dmi'
  icon_state = ""
  enemy = 1
  health = 21000000
  attack = 2450000
  defence = 2000000
  reiatsu = 2500000
  healthwas = 21000000
  healthgain = 40
  reigain = 20
  strgain = 5
  defgain = 5
  reipgain = 5
  expgain = 800
  spawntime = 360
  New()
   src.overlays += /obj/menos2
   src.overlays += /obj/menos3
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0&&M.Gowner != src)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar"||M.hollowprotection&&M.race == "Espada")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,10)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
    spawn(4)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0

mob
 hollowdemi
  name = "{NPC}Demi Hollow"
  icon = 'hollowdemi.dmi'
  icon_state = ""
  enemy = 1
  health = 8000
  attack = 1300
  defence = 1200
  healthwas = 6000
  healthgain = 3
  reigain = 3
  strgain = 1
  defgain = 1
  reipgain = 3
  expgain = 80
  spawntime = 60
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Espada"||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
    spawn(3)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0

mob
 hollow
  name = "{NPC}Hollow"
  icon = 'hollow.dmi'
  icon_state = ""
  enemy = 1
  health = 18000
  attack = 3500
  defence = 3000
  reiatsu = 3000
  healthwas = 18000
  healthgain = 9
  reigain = 9
  strgain = 3
  defgain = 3
  reipgain = 2
  expgain = 130
  spawntime = 200
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Espada"||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,25)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
    spawn(3)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0

mob
 var
  tmp/fighting = 0


obj
 menos2
  icon = 'meno.dmi'
  icon_state = "1"
  pixel_y = 32
  layer = 3243
obj
 menos3
  icon = 'meno.dmi'
  icon_state = "2"
  pixel_y = 64
  layer = 3243
obj
 strong1
  icon = 'hollowstrong.dmi'
  icon_state = "downleft"
  pixel_x = -32
  layer = 3243
obj
 strong2
  icon = 'hollowstrong.dmi'
  icon_state = "downright"
  pixel_x = 32
  layer = 3243
obj
 strong3
  icon = 'hollowstrong.dmi'
  icon_state = "up"
  pixel_y = 32
  layer = 3243
obj
 strong4
  icon = 'hollowstrong.dmi'
  icon_state = "upright"
  pixel_y = 32
  pixel_x = 32
  layer = 3243
obj
 strong5
  icon = 'hollowstrong.dmi'
  icon_state = "upleft"
  pixel_y = 32
  pixel_x = -32
  layer = 3243
mob
 var
  var/ceroc = 0
mob
 stronghollow
  name = "{NPC}Strong Hollow"
  icon = 'hollowstrong.dmi'
  icon_state = ""
  enemy = 1
  health = 50000
  attack = 6500
  defence = 4000
  reiatsu = 7000
  healthwas = 50000
  healthgain = 15
  reigain = 10
  strgain = 4
  defgain = 4
  reipgain = 3
  expgain = 380
  spawntime = 240
  New()
   src.overlays += /obj/strong1
   src.overlays += /obj/strong2
   src.overlays += /obj/strong3
   src.overlays += /obj/strong4
   src.overlays += /obj/strong5
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Espada"||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,10)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0

    spawn(4)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
mob
 var
  tmp/vailast = 0
mob
 arrancar1
  name = "{NPC}Numero Arrancar"
  icon = 'hollowarrancar.dmi'
  icon_state = ""
  enemy = 1
  rundelay = 0
  health = 28000000
  attack = 4950000
  defence = 4900000
  reiatsu = 4900000
  healthwas = 28000
  healthgain = 25
  reigain = 15
  strgain = 9
  defgain = 9
  reipgain = 9
  expgain = 2200
  spawntime = 1000
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Espada"||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,7)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
    spawn(2)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
mob
 shinigamilieu
  name = "{NPC}Shinigami Lieutenant"
  icon = 'shinigamis.dmi'
  icon_state = "lieu"
  enemy = 1
  rundelay = 0
  health = 20000
  attack = 3650
  defence = 3500
  reiatsu = 3500
  spawntime = 500
  healthwas = 20000
  healthgain = 40
  reigain = 20
  strgain = 5
  defgain = 5
  reipgain = 5
  expgain = 800
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0&&M.Gowner != src)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race != "Vaizard"||M.hollowprotection&&M.race != "Hollow"||M.hollowprotection&&M.race != "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,10)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(8) << "<b>[src]: Destruction Spell No.33! Soukatsui!"
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/soukatsui(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(8) << "<b>[src]: Destruction Spell No.33! Soukatsui!"
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/soukatsui(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(50)
         src.ceroc = 0
    spawn(3)
    goto serp
mob
 shinigamicaptain
  name = "{NPC}Shinigami Captain"
  icon = 'shinigamis.dmi'
  icon_state = "captain"
  enemy = 1
  rundelay = 0
  health = 65000
  attack = 10150
  defence = 10800
  reiatsu = 10000
  spawntime = 1000
  healthwas = 65000
  healthgain = 25
  reigain = 15
  strgain = 9
  defgain = 9
  reipgain = 9
  expgain = 2200
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0&&M.Gowner != src)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race != "Vaizard"||M.hollowprotection&&M.race != "Hollow"||M.hollowprotection&&M.race != "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,10)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/crack(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(10)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/crack(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(10)
         src.ceroc = 0
    spawn(3)
    goto serp
mob
 var
  tmp/vert = 0
obj
 ccharge
  icon = 'cerocharge.dmi'
  layer = 100
  zer = 1
  New()
   spawn(8)
   del src
mob
 arrancar2
  name = "{NPC}Espada Arrancar"
  icon = 'hollowarrancars.dmi'
  icon_state = ""
  enemy = 1
  rundelay = 0
  health = 7000000000000
  attack = 1415000000000
  defence = 1280000000000
  reiatsu = 1450000000000
  healthwas = 7000000000000
  expgain = 400000000000
  healthgain = 500000
  reigain = 400000
  strgain = 200000
  defgain = 200000
  reipgain = 200000
  spawntime = 1600
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Espada"||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,6)
      if(src.random == 1)
       view(src,8) << "<b><font color = red>[src]: Cero!"
       var/WE = new/obj/ccharge(src.loc)
       WE:dir = src.dir
       sleep(8)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         M.moving = 0
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
    spawn(1)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
mob
 hitchigo
  name = "{NPC}Inner Hollow"
  icon = 'ichigohollow.dmi'
  icon_state = ""
  vailast = 1
  health = 7000000
  attack = 1400000
  defence = 1300000
  rundelay = 0
  New()
   src.hitchigo()
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		flick("spin",src)
	 		if(damage > 1)
	 		 P.mdefence += rand(0,6)
	 		 P.defence += rand(0,6)
	 		else
	 		 P.mdefence += rand(0,3)
	 		 P.defence += rand(0,3)
	 		P.Death(src)
	  	src.fighting = 1
	  	sleep(10)
	 		src.fighting = 0
mob
 proc
  hitchigo()
   gar
    src.random = rand(1,10)
    if(src.random == 2||src.random == 3)
     for(var/mob/M in oview(20))
      step_towards(src,M)
      sleep(1)
      step_towards(src,M)
      sleep(1)
      step_towards(src,M)
      sleep(1)
      step_towards(src,M)
      sleep(1)
      step_towards(src,M)
      sleep(1)
      step_towards(src,M)
    if(src.random == 5||src.random == 6)
     if(src.dir == NORTH)
		 			var/obj/yaiba/A = new /obj/yaiba/
		 			var/obj/yaiba2/B = new /obj/yaiba2/
		 			var/obj/yaiba1/C = new /obj/yaiba1/
		 		 A.icon = 'getsugablack.dmi'
		 		 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
		 			A.loc = locate(src.x, src.y, src.z)
		 			C.loc = locate(src.x+1, src.y, src.z)
		 			B.loc = locate(src.x-1, src.y, src.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(src.dir == SOUTH)
			 		var/obj/yaiba/A = new /obj/yaiba/
			 		var/obj/yaiba1/B = new /obj/yaiba1/
			 		var/obj/yaiba2/C = new /obj/yaiba2/
			 	 A.icon = 'getsugablack.dmi'
					 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y, src.z)
			 		C.loc = locate(src.x+1, src.y, src.z)
			 		B.loc = locate(src.x-1, src.y, src.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(src.dir == WEST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 	 A.icon = 'getsugablack.dmi'
					 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y+1, src.z)
			 		C.loc = locate(src.x, src.y, src.z)
			 		B.loc = locate(src.x, src.y-1, src.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(src.dir == EAST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 	 A.icon = 'getsugablack.dmi'
			 	 B.icon = 'getsugablack.dmi'
					 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y-1, src.z)
			 		C.loc = locate(src.x, src.y, src.z)
			 		B.loc = locate(src.x, src.y+1, src.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 if(src.random == 7)
     if(src.dir == NORTH)
		 			var/obj/yaiba/A = new /obj/yaiba/
		 			var/obj/yaiba2/B = new /obj/yaiba2/
		 			var/obj/yaiba1/C = new /obj/yaiba1/
		 		 A.icon = 'getsugablack.dmi'
		 		 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
		 			A.loc = locate(src.x, src.y, src.z)
		 			C.loc = locate(src.x+1, src.y, src.z)
		 			B.loc = locate(src.x-1, src.y, src.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(src.dir == SOUTH)
			 		var/obj/yaiba/A = new /obj/yaiba/
			 		var/obj/yaiba1/B = new /obj/yaiba1/
			 		var/obj/yaiba2/C = new /obj/yaiba2/
			 	 A.icon = 'getsugablack.dmi'
					 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y, src.z)
			 		C.loc = locate(src.x+1, src.y, src.z)
			 		B.loc = locate(src.x-1, src.y, src.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(src.dir == WEST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 	 A.icon = 'getsugablack.dmi'
					 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y+1, src.z)
			 		C.loc = locate(src.x, src.y, src.z)
			 		B.loc = locate(src.x, src.y-1, src.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(src.dir == EAST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 	 A.icon = 'getsugablack.dmi'
			 	 B.icon = 'getsugablack.dmi'
					 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y-1, src.z)
			 		C.loc = locate(src.x, src.y, src.z)
			 		B.loc = locate(src.x, src.y+1, src.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 	for(var/mob/M in oview(50))
			 	 src.loc = M.loc
			 	 step(src,rand(1.10))
			 	 sleep(1)
			 	 step(M,M.dir)
			 	 sleep(1)
			 	 step(M,M.dir)
			 	 sleep(1)
			 	 src.dir = src.dir
			  if(src.dir == NORTH)
		 			var/obj/yaiba/A = new /obj/yaiba/
		 			var/obj/yaiba2/B = new /obj/yaiba2/
		 			var/obj/yaiba1/C = new /obj/yaiba1/
		 		 A.icon = 'getsugablack.dmi'
		 		 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
		 			A.loc = locate(src.x, src.y, src.z)
		 			C.loc = locate(src.x+1, src.y, src.z)
		 			B.loc = locate(src.x-1, src.y, src.z)
		 			A.dir = NORTH
		 			B.dir = NORTH
			 		C.dir = NORTH
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,NORTH)
			 		walk(C,NORTH)
			 		walk(B,NORTH)
				 if(src.dir == SOUTH)
			 		var/obj/yaiba/A = new /obj/yaiba/
			 		var/obj/yaiba1/B = new /obj/yaiba1/
			 		var/obj/yaiba2/C = new /obj/yaiba2/
			 	 A.icon = 'getsugablack.dmi'
					 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y, src.z)
			 		C.loc = locate(src.x+1, src.y, src.z)
			 		B.loc = locate(src.x-1, src.y, src.z)
			 		A.dir = SOUTH
			 		B.dir = SOUTH
			 		C.dir = SOUTH
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,SOUTH)
			 		walk(C,SOUTH)
			 		walk(B,SOUTH)
			 	if(src.dir == WEST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 	 A.icon = 'getsugablack.dmi'
					 B.icon = 'getsugablack.dmi'
		 		 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y+1, src.z)
			 		C.loc = locate(src.x, src.y, src.z)
			 		B.loc = locate(src.x, src.y-1, src.z)
			 		A.dir = WEST
			 		B.dir = WEST
			 		C.dir = WEST
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,WEST)
			 		walk(C,WEST)
			 		walk(B,WEST)
			 	if(src.dir == EAST)
			 		var/obj/yaiba1/A = new /obj/yaiba1/
			 		var/obj/yaiba2/B = new /obj/yaiba2/
			 		var/obj/yaiba/C = new /obj/yaiba/
			 	 A.icon = 'getsugablack.dmi'
			 	 B.icon = 'getsugablack.dmi'
					 C.icon = 'getsugablack.dmi'
			 		A.loc = locate(src.x, src.y-1, src.z)
			 		C.loc = locate(src.x, src.y, src.z)
			 		B.loc = locate(src.x, src.y+1, src.z)
			 		A.dir = EAST
			 		B.dir = EAST
			 		C.dir = EAST
			 		A.Gowner = src
			 		B.Gowner = src
			 		C.Gowner = src
			 		walk(A,EAST)
			 		walk(C,EAST)
			 		walk(B,EAST)
			 if(src.random == 8)
			  step(src,rand(1,10))
			  sleep(1)
			  step(src,rand(1,10))
			  sleep(1)
			  step(src,rand(1,10))
			  sleep(1)
			  step(src,rand(1,10))
    if(src.random == 9)
     for(var/mob/M in oview(100))
      src.loc = M.loc
    if(src.random == 10)
     src.icon_state = "spin"
     view(src) << "<b>Inner Spirit: HAHAHAHAHAHAHA"
     sleep(10)
     for(var/mob/M in oview(2))
      var/damage = rand(1000,100000)
      M.health -= damage
      view(usr,8) << "<b><font color = red>[src] attacked [M] for [damage] damage!"
      M.Death(src)
     sleep(10)
     src.icon_state = ""
    spawn(5)
    goto gar
obj
 Adjucha1
  icon = 'Adjucha.dmi'
  icon_state = "downleft"
  pixel_x = -32
  layer = 3243
obj
 Adjucha2
  icon = 'Adjucha.dmi'
  icon_state = "downright"
  pixel_x = 32
  layer = 3243
obj
 Adjucha3
  icon = 'Adjucha.dmi'
  icon_state = "up"
  pixel_y = 32
  layer = 3243
obj
 Adjucha4
  icon = 'Adjucha.dmi'
  icon_state = "upright"
  pixel_y = 32
  pixel_x = 32
  layer = 3243
obj
 Adjucha5
  icon = 'Adjucha.dmi'
  icon_state = "upleft"
  pixel_y = 32
  pixel_x = -32
  layer = 3243
mob
 Adjucha
  name = "{NPC}Adjucha"
  icon = 'Adjucha.dmi'
  icon_state = ""
  enemy = 1
  health = 50000000
  attack = 650000
  defence = 4000000
  reiatsu = 7000000
  healthwas = 50000000
  healthgain = 150000
  reigain = 100000
  strgain = 40000
  defgain = 40000
  reipgain = 30000
  expgain = 3800000
  spawntime = 2400000
  New()
   src.overlays += /obj/Adjucha1
   src.overlays += /obj/Adjucha2
   src.overlays += /obj/Adjucha3
   src.overlays += /obj/Adjucha4
   src.overlays += /obj/Adjucha5
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar"||M.hollowprotection&&M.race == "Espada")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,10)
      if(src.random == 1)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         view(src,8) << "<b><font color = red>[src]: Cero!"
         var/WE = new/obj/ccharge(src.loc)
         WE:dir = src.dir
         sleep(8)
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0

    spawn(4)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 1,src.attack)-M.defence / 1
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
mob
 Vasto
  name = "{NPC}Vasto Lorde"
  icon = 'Vasto Lorde.dmi'
  icon_state = ""
  enemy = 1
  rundelay = 0
  health = 70000000
  attack = 14150000
  defence = 12800000
  reiatsu = 14500000
  healthwas = 70000000
  expgain = 4000000
  healthgain = 50000
  reigain = 40000
  strgain = 20000
  defgain = 20000
  reipgain = 20000
  spawntime = 1600000
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == "Espada"||M.hollowprotection&&M.race == "Hollow"||M.hollowprotection&&M.race == "Arrancar")
      M.health += 0
     else
      step_towards(src,M)
      src.random = rand(1,6)
      if(src.random == 1)
       view(src,8) << "<b><font color = red>[src]: Cero!"
       var/WE = new/obj/ccharge(src.loc)
       WE:dir = src.dir
       sleep(8)
       if(src.x == M.x)
        if(!src.ceroc)
         src.ceroc = 1
         if(src.y > M.y)
          src.dir = SOUTH
         if(src.y < M.y)
          src.dir = NORTH
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
       if(src.y == M.y)
        if(!src.ceroc)
         src.ceroc = 1
         M.moving = 0
         if(src.x > M.x)
          src.dir = WEST
         if(src.x < M.x)
          src.dir = EAST
         var/K = new/obj/cero(usr.loc)
         K:Gowner = usr
         K:dir = usr.dir
         walk(K,usr.dir)
         spawn(45)
         src.ceroc = 0
    spawn(1)
    goto serp
  Bump(mob/M)
   ..()
	 	var/mob/P = M
	 	if(src.fighting)
	 	 return
	 	if(istype(M,/mob/))
	 	 if(M.enemy)
	 	  return
	 	 if(M.ispedal)
	 	  return
	 		var/damage = rand(src.attack / 2,src.attack)-M.defence / 2
	 		if(damage < 1)
	 		 damage = 1
	 		P.health -= damage
	 		view(src,8) << "<b><font color = red>[src] attacked [P] for [damage] damage!"
	 		P.Death(src)
	  	src.frozen = 1
	  	sleep(10)
	 		src.frozen = 0
mob
 soul
  name = "{NPC}Soul"
  icon = 'soul.dmi'
  icon_state = ""
  enemy = 1
  rundelay = 0
  health = 700
  attack = 141
  defence = 128
  reiatsu = 145
  healthwas = 700
  expgain = 400
  healthgain = 5000
  reigain = 400
  strgain = 200
  defgain = 200
  reipgain = 200
  spawntime = 1
  New()
   src.oldspot = src.loc
   serp
    for(var/obj/M in oview(2))
     if(M.zer == 0)
      step_away(src,M)
    for(var/mob/zabimaru/M in oview(1))
     step_away(src,M)
    for(var/mob/M in oview(10))
     if(M.enemy||M.npc||M.ispedal||M.hollowprotection&&M.race == ""||M.hollowprotection&&M.race == ""||M.hollowprotection&&M.race == "")
      M.health += 0
     else
      step_rand(src)
    spawn(15)
    goto serp
  Bump(mob/M)
   ..()
