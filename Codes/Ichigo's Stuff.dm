mob
 special
  verb
   Give_Special_Verb(mob/M in world)
    set name = "Give Special Verb"
    set category = "GM"
    switch(input("What special verb do you want to give [M]?") in list("Inner Hollow","Arrancar Release","Aura","Special Verb","Prank Kill","Take Special Verb","Fly",/*"Owner Verbs",*/"Cancel"))
     if("Inner Hollow")
      M.verbs += /mob/special/verb/Inner_Mode
      world << "<font color=red>[usr] has given [M] the verb 'Inner Hollow'! "
     if("Arrancar Release")
      M.verbs += /mob/special/verb/Arrancar_Release
      world << "<font color=red>[usr] has given [M] the verb 'Arrancar Release'! "
     if("Aura")
      M.verbs += /mob/special/verb/Aura_On
      world << "<font color=red>[usr] has given [M] the verb 'Aura'! "
     if("Special Verb")
      M.verbs += /mob/special/verb/Give_Special_Verb
      world << "<font color=red>[usr] has given [M] the verb 'Give Special Verbs'! "
     if("Prank Kill")
      M.verbs += /mob/GM4/verb/Prank_Kill
      world << "<font color=red>[usr] has given [M] the verb 'Prank Kill'! "
     if("Take Special Verb")
      M.verbs += /mob/special/verb/Take_Special_Verb
      world << "<font color=red>[usr] has given [M] the verb 'Take Special Verb'! "
     if("Fly")
      M.verbs += /mob/special/verb/Fly
      world << "<font color=red>[usr] has given [M] verb, 'Fly'!"
     /*if("Owner Verbs")
      M.verbs += typesof(/mob/Owner/verb)
      world << "<font color=red>[usr] has given [M] some Owner Verbs!"*/


mob
 special
  verb
   Take_Special_Verb(mob/M in world)
    set name = "Take Special Verb"
    set category = "GM"
    switch(input("What special verb do you want to take from [M]?") in list("Inner Hollow","Arrancar Release","Aura","Special Verb","Prank Kill","Take Special Verb","Fly",/*"Owner Verbs",*/"Cancel"))
     if("Inner Hollow")
      M.verbs -= /mob/special/verb/Inner_Mode
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Inner Hollow'! "
     if("Arrancar Release")
      M.verbs -= /mob/special/verb/Arrancar_Release
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Arrancar Release'! "
     if("Aura")
      M.verbs -= /mob/special/verb/Aura_On
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Aura'! "
     if("Special Verb")
      M.verbs -= /mob/special/verb/Give_Special_Verb
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Give Special Verbs'! "
     if("Prank Kill")
      M.verbs -= /mob/GM4/verb/Prank_Kill
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Prank Kill'! "
     if("Take Special Verb")
      M.verbs -= /mob/special/verb/Take_Special_Verb
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Take Special Verb'! "
     if("Fly")
      M.verbs -= /mob/special/verb/Fly
      world << "<font color=blue>[usr] has taken [M]'s verb, 'Fly'!"
     /*if("Owner Verbs")
      M.verbs -= typesof(/mob/Owner/verb)
      world << "<font color=blue>[usr] has taken [M]'s Owner Verbs!"*/

///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////
//Now the actual verbs for the commands above.. xD/////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////////////




/*mob
 verb
  Come_Back_From_Being_AFK
   set category = "Commands"
    world << "[usr] Is Back from being AFK."
	usr.AFKcheckin = 0
	usr.overlays -= 'AFK.dmi'
	usr.verbs -= /mob/verb/Come_Back_From_Being_AFK
	usr.verbs += /mob/verb/Go_AFK

mob
 verb
  Go_AFK
   set category = "Commands"
    world << "[usr] Is Now AFK!"
	usr.AFKcheckin = 1
	usr.overlays += 'AFK.dmi'
	usr.verbs -= /mob/verb/Go_AFK
	usr.verbs += /mob/verb/Come_Back_From_Being_AFK*/


mob
 special
  verb
   Fly()
    set category = "Fighting"
    usr.verbs -= /mob/special/verb/Fly
    view()<< "<b>[usr] started to walk in the air!"
    usr.overlays += '0.dmi'
    usr.density = 0
    usr.rundelay = -9999999
    usr.verbs += /mob/special/verb/Land



mob
 special
  verb
   Land()
    set category = "Fighting"
    usr.verbs -= /mob/special/verb/Land
    view()<< "<b>[usr] has landed on the ground!"
    usr.overlays -= '0.dmi'
    usr.density = 1
    usr.rundelay = 2
    usr.verbs += /mob/special/verb/Fly

mob
 special
  verb
   Arrancar_Release()
   	set category = "Fighting"
    if(usr.rei < 2000)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     usr.firing = 1
     usr.rei -= 2000
   	usr << "<b><i>You release your Zanpakuto!"
   	usr.verbs -= /mob/special/verb/Arrancar_Release
    usr.verbs += /mob/special/verb/Turn_Off_Arrancar_Release
    //usr.verbs += /mob/special/verb/Dark_Cero
   	sleep(3)
   	view()<<"<b><FONT FACE=Palatino Linotype><FONT COLOR=#808080>[src]'s Zanpakuto has been released!"
   	usr.attack += usr.attack/1.5
   	usr.defence += usr.defence/1.5
   	usr.overlays += /obj/AA
   	sleep(12)
   	icon='arrancarshikai.dmi'
   	usr.overlays += 'Aura-.dmi'
   	sleep(13)
   	usr.overlays -= /obj/AA
   	overlays += /obj/HalfVai
   	sleep(5)
   	overlays -= /obj/HalfVai
   	overlays += /obj/ArrancarRelease
   	density= 1
    usr.rundelay = -3
    usr.firing = 1
    sleep(1)
    usr.firing = 0

mob
 special
  verb
   Turn_Off_Arrancar_Release()
   	set category = "Fighting"
   	usr.attack=usr.mattack
   	usr.defence=usr.mdefence
   	icon='Base.dmi'
   	usr << "<b><i>You seal your Zanpakuto!"
   	//usr.overlays -= 'White Shinisuit.dmi'
   	sleep(3)
   	view()<<"<b><FONT FACE=Palatino Linotype><FONT COLOR=#808080>[usr] seals their Zanpakuto!"
   	usr.overlays += /obj/AA1
   	sleep(12)
   	icon='Base.dmi'
   	usr.overlays += 'arrancar.dmi'
   	usr.overlays -= 'Aura-.dmi'
   	sleep(13)
   	overlays += /obj/HalfVaiOff
   	sleep(5)
   	overlays -= /obj/HalfVaiOff
   	overlays -= /obj/ArrancarRelease
   	usr.overlays -= /obj/AA1
   	density= 1
    usr.rundelay = 2
    usr.ninja = 0
    //usr.verbs -= /mob/special/verb/Dark_Cero
    usr.verbs += /mob/special/verb/Arrancar_Release
    usr.verbs -= /mob/special/verb/Turn_Off_Arrancar_Release
   	sleep(50)
   	return






mob
 special
  verb
   Inner_Mode()
   	set category = "Fighting"
    if(usr.rei < 20000000)
     usr << "<b>Your reiatsu is too low!"
     return
    if(usr.safe)
     return
    if(!usr.firing)
     usr.firing = 1
     usr.rei -= 20000000
   	usr << "<b><i>You let your Inner Hollow take over!"
   	usr.verbs -= /mob/special/verb/Inner_Mode
    usr.verbs += /mob/special/verb/Normal_Mode
    //usr.verbs += /mob/special/verb/Dark_Cero
   	sleep(3)
   	view()<<"<b><FONT FACE=Palatino Linotype><FONT COLOR=#808080>[src]'s Inner Hollow has been Unleashed!"
   	usr.attack += usr.attack/1.5
   	usr.defence += usr.defence/1.5
   	usr.overlays += /obj/AA
   	sleep(12)
   	usr.overlays += 'WhiteShiniSuit.dmi'
   	sleep(13)
   	usr.overlays -= /obj/AA
   	icon='A.dmi'
   	overlays += /obj/HalfVai
   	sleep(5)
   	overlays -= /obj/HalfVai
   	overlays += /obj/Half_Vai_Mask
   	density= 1
    usr.rundelay = -3
    usr.firing = 1
    /*usr.verbs -= /mob/special/verb/Inner_Mode
    usr.verbs += /mob/special/verb/Normal_Mode*/
    sleep(1)
    usr.firing = 0



    /*src.INNER = 1
else if(usr.)
    icon='Base.dmi'
    usr.INNER = 0
   	if(usr.rei <= 100000)
	    usr << "<b>Your reiatsu is too low!"
		return
    if(usr.resting == 1)
	    usr << "<b>You can't do this while resting."
	    return

	    		src.verbs += /mob/special/verb/Inner_Mode
		src.verbs += /mob/special/verb/Normal_Mode


	if(usr.safe)
		usr << "<b>You are in safe zone!"
		return
    usr.rei -= 100000
	if("Go AFK")
			if(src.AFK)
				world << "[src] Is Back from being AFK!."
				src.AFK = 0
				src.overlays -= 'AFK.dmi'
			else
				world << "[src] Is Now AFK."
				src.AFK = 1
				src.overlays += 'AFK.dmi'
*/
mob
 special
  verb
   Normal_Mode()
   	set category = "Fighting"
   	usr.attack=usr.mattack
   	usr.defence=usr.mdefence
   	icon='Base.dmi'
   	usr << "<b><i>You take control of your body!"
   	//usr.overlays -= 'White Shinisuit.dmi'
   	sleep(3)
   	view()<<"<b><FONT FACE=Palatino Linotype><FONT COLOR=#808080>[usr] has complete control over their body!"
   	usr.overlays += /obj/AA1
   	sleep(12)
   	usr.overlays -= 'WhiteShiniSuit.dmi'
   	sleep(13)
   	overlays += /obj/HalfVaiOff
   	sleep(5)
   	overlays -= /obj/HalfVaiOff
   	overlays -= /obj/Half_Vai_Mask
   	icon='Base.dmi'
   	usr.overlays -= /obj/AA1
   	density= 1
    usr.rundelay = 2
    usr.ninja = 0
    //usr.verbs -= /mob/special/verb/Dark_Cero
    usr.verbs += /mob/special/verb/Inner_Mode
    usr.verbs -= /mob/special/verb/Normal_Mode
   	sleep(50)
   	return





























   	//DAYY AND NIGHT!!!!!!!





world
	area = /area/outside

	New()
		..()
		for(var/area/outside/O in world)
			spawn() O.daycycle()


area
	outside
		layer = 99999999999999999999999
		var
			lit = 1
			obj/weather/Weather
		proc
			daycycle()
				lit = 1 - lit
				if(lit)
					overlays += 'black25.dmi'
					sleep(3)
					overlays -= 'black25.dmi'
					overlays += 'black50.dmi'
				else
					overlays -= 'black50.dmi'
					overlays += 'black25.dmi'
					sleep(3)
					overlays -= 'black25.dmi'
				spawn(20000) daycycle()


			SetWeather(WeatherType)
				if(Weather)
					if(istype(Weather,WeatherType)) return
					overlays -= Weather
					del(Weather)
				if(WeatherType)
					Weather = new WeatherType()
					overlays += Weather



	inside
		luminosity = 1

obj/weather
	layer = 7

	rain
		icon = 'rain.dmi'

	snow
		icon = 'snow.dmi'

////////////////////////////////////////////////////////////////////////////////////////////////
/////////////The bottom creates lag, so wont be added till I find a way it wont/////////////////
////////////////////////////////////////Rain////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
/*



world
	area = /area/rain

	New()
		..()
		for(var/area/rain/O in world)
			spawn() O.daycycle()


area
	rain
		layer = 9999999999999999999999
		var
			lit = 1
			obj/weather/Weather
		proc
			daycycle()
				lit = 1 - lit
				if(lit)
					overlays += 'rain.dmi'
				else
					overlays -= 'rain.dmi'
				spawn(3000) daycycle()


			SetWeather(WeatherType)
				if(Weather)
					if(istype(Weather,WeatherType)) return
					overlays -= Weather
					del(Weather)
				if(WeatherType)
					Weather = new WeatherType()
					overlays += Weather



	inside
		luminosity = 1

////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////Snow////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////
////////////////////////////////////////////////////////////////////////////////////////////////

world
	area = /area/snow

	New()
		..()
		for(var/area/snow/O in world)
			spawn() O.daycycle()


area
	snow
		layer = 9999999999999999999999
		var
			lit = 1
			obj/weather/Weather
		proc
			daycycle()
				lit = 1 - lit
				if(lit)
					overlays += 'snow.dmi'
				else
					overlays -= 'snow.dmi'
				spawn(3000) daycycle()


			SetWeather(WeatherType)
				if(Weather)
					if(istype(Weather,WeatherType)) return
					overlays -= Weather
					del(Weather)
				if(WeatherType)
					Weather = new WeatherType()
					overlays += Weather



	inside
		luminosity = 1*/
