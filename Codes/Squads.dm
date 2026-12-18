mob/Squad_Captain
	verb
		Squad_Invite()
			set category = "Squad"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == "Ryoka")
						if(M.race == "Shinigami")
							Menu.Add(M)
			var/mob/M = input("Who do you want to recruit?","Squad [usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				switch(alert(M,"Do you want to join Squad [usr.squad]?","","Yes","No"))
					if("Yes")
						M.squad = usr.squad
						M.status = "Member"
						M.Give_Squad_Verbs()
      world << "<b><font color = yellow>Squad Info: [M] has joined Squad [usr.squad]!"
					if("No")
						usr << "[M] has rejected!"
						return

		Teleport_To_Meeting_Room()
			set category = "Squad"
			usr.loc=locate(164,11,4)


		Teleport_Out_Of_Meeting_Room()
			set category = "Squad"
			usr.loc=locate(119,164,4)


		Squad_Boot()
			set category = "Squad"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == usr.squad)
						Menu.Add(M)
			var/mob/M = input("Who do you want to boot from the Squad?","Squad [usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				if(M.status == "Captain")
					alert("You cannot boot the Captain!")
					return
				switch(alert("Are you sure that you want to boot [M] from Squad [usr.squad]?","","Yes","No"))
					if("Yes")
						world << "<b><font color = yellow>Squad Info: [usr] has booted [M] from Squad [usr.squad]!"
						M.leavesquad()
						M.squad = "Ryoka"
						M.status = "Member"
					if("No")
						return
		Squad_Promote()
			set category = "Squad"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == usr.squad)
						Menu.Add(M)
			var/mob/M = input("Who do you want to promote/demote?","[usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
			 switch(input("Do you want to promote or demote [M]?")in list("Promote","Demote","Cancel"))
		 		if("Promote")
		 			if(M.status == "Captain")
		 				usr << "You can't promote the Captain."
		 			else
			 			M.status = "Lieutenant"
			 			M.Give_Squad_Verbs()
		 		if("Demote")
		 			if(M.status == "Captain")
		 				usr << "You can't demote the Captain."
		 			if(M.status == "Member")
		 				usr << "He is already a rank of Member and can't be demoted anymore."
		 			else
		 				M.status = "Member"
		 				M.Give_Squad_Verbs()
				if("Cancel")
					return
		Squad_Announce(T as text)
			set category = "Squad"
			var/list/L
			L = list("font size")
			if(lentext(T) > 400)
				alert("Your message must be less than 400 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
				 X << "<font size=1><font color = silver><b><center>[usr.status] [usr] would like to announce to the Squad:<center><br>[T]"
mob/Squad_Verbs
	verb
		Squad_Say(T as text)
			set category = "Squad"

			var/list/L
			L = list("font size")

			if(lentext(T) > 300)
				alert("Your message must be less than 300 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
					X << "<b><font color = yellow>(Squad Say)([src.status])[src.name]: [T]"

		Teleport_Soul_Society()
			set category = "Squad"
			usr.loc=locate(119,164,4)


		Squad_Who()
			set category = "Squad"
			var/tmp/C = 0
  	usr << "<font size=1><b><font color=yellow><center>-Online Squad Members-"
  	for(var/mob/M in world)
  		if(M.squad == usr.squad)
  			C += 1
  			usr << "<font size=1><b><font color=red>[M.status] [M.name]"
  	usr << "<b><font color = red>[C] Squad Members Online!"
		Squad_Leave()
			set category = "Squad"
			switch(alert("Are you sure about leaving [src.squad]?","","Yes","No"))
				if("Yes")
					src.leavesquad()
					world << "<b><font color = yellow>Squad Info: [usr] has left Squad [usr.squad]!"
					src.squad = "Ryoka"
					src.status = "Member"
				if("No")
					return



mob
	proc
		Give_Squad_Verbs()
			if(src.status == "Captain")
				src.verbs += typesof(/mob/Squad_Captain/verb)
				src.verbs += typesof(/mob/Squad_Verbs/verb)
			if(src.status == "Lieutenant")
				src.verbs += /mob/Squad_Captain/verb/Squad_Boot
				src.verbs += /mob/Squad_Captain/verb/Squad_Announce
				src.verbs += typesof(/mob/Squad_Verbs/verb)
			if(src.status == "Member")
				src.verbs += typesof(/mob/Squad_Verbs/verb)
				src.verbs -= typesof(/mob/Squad_Captain/verb)
	 leavesquad()
			src.verbs -= typesof(/mob/Squad_Captain/verb)
			src.verbs -= typesof(/mob/Squad_Verbs/verb)





/*mob/Espada_Leader
	verb
		Espada_Invite()
			set category = "Espada"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == "")
						if(M.race == "Arrancar")
							Menu.Add(M)
			var/mob/M = input("Who do you want to recruit?","[usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				switch(alert(M,"Do you want to join the [usr.squad]?","","Yes","No"))
					if("Yes")
						EspadaMembers += 1
						M.squad = usr.squad
						M.status = "Member"
						M.Give_Espada_Verbs()
      world << "<b><font color = yellow>Espada Info: [M] has joined the [usr.squad]!"
					if("No")
						usr << "[M] has rejected!"
						return
		Espada_Boot()
			set category = "Espada"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(!M.client) continue
				if(M.name != usr.name)
					if(M.squad == usr.squad)
						Menu.Add(M)
			var/mob/M = input("Who do you want to boot from the Espada?","[usr.squad]") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
				if(M.status == "Leader")
					alert("You cannot boot the Leader!")
					return
				switch(alert("Are you sure that you want to boot [M] from the [usr.squad]?","","Yes","No"))
					if("Yes")
						world << "<b><font color = yellow>Espada Info: [usr] has booted [M] from the [usr.squad]!"
						M.leaveespada()
						M.squad = ""
						M.status = ""
					if("No")
						return
		Espada_Announce(T as text)
			set category = "Espada"
			var/list/L
			L = list("font size")
			if(lentext(T) > 400)
				alert("Your message must be less than 400 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
				 X << "<font size=1><font color = silver><b><center>[usr.status] [usr] would like to announce to the Espada:<center><br>[T]"
		Espada_Number(mob/M in usr.squad)
			switch(input("What number would you like to give them?"in list("1","2","3","4","5","6","7","9","10","11","12","13")))
				if("1")
					number="1"
					M<<"You are now number 1 in the Espadas!!"
				if("2")
					number="2"
					M<<"You are now number 2 in the Espadas!!"
				if("3")
					number="1"
					M<<"You are now number 3 in the Espadas!!"
				if("4")
					number="1"
					M<<"You are now number 4 in the Espadas!!"
				if("5")
					number="1"
					M<<"You are now number 5 in the Espadas!!"
				if("6")
					number="1"
					M<<"You are now number 6 in the Espadas!!"
				if("7")
					number="1"
					M<<"You are now number 7 in the Espadas!!"
				if("8")
					number="1"
					M<<"You are now number 8 in the Espadas!!"
				if("9")
					number="1"
					M<<"You are now number 9 in the Espadas!!"
				if("10")
					number="1"
					M<<"You are now number 10 in the Espadas!!"
				if("11")
					number="1"
					M<<"You are now number 11 in the Espadas!!"
				if("12")
					number="1"
					M<<"You are now number 12 in the Espadas!!"
				if("13")
					number="1"
					M<<"You are now number 13 in the Espadas!!"
mob/Espada_Verbs
	verb
		Espada_Say(T as text)
			set category = "Espada"

			var/list/L
			L = list("font size")

			if(lentext(T) > 300)
				alert("Your message must be less than 300 characters!")
				return
			for(var/X in L)
				if(findtext(T,X))
					alert("You can not change your font size.")
					return
			for(var/mob/X in world)
				if(X.squad == usr.squad)
					X << "<b><font color = yellow>(Espada Say)([src.status])[src.name]: [T]"


		Espada_Who()
			set category = "Espada"
			var/tmp/C = 0
  	usr << "<font size=1><b><font color=yellow><center>-Online Espada Members-"
  	for(var/mob/M in world)
  		if(M.squad == usr.squad)
  			C += 1
  			usr << "<font size=1><b><font color=red>[M.status] [M.name]"
  	usr << "<b><font color = red>[C] Espada Members Online!"
		Espada_Leave()
			set category = "Espada"
			switch(alert("Are you sure about leaving the [src.squad]?","","Yes","No"))
				if("Yes")
					src.leaveespada()
					world << "<b><font color = yellow>Espada Info: [usr] has left the [usr.squad]!"
					src.squad = ""
					src.status = ""
				if("No")
					return

mob
	proc
		Give_Espada_Verbs()
			if(src.status == "Leader")
				src.verbs += typesof(/mob/Espada_Leader/verb)
				src.verbs += typesof(/mob/Espada_Verbs/verb)
			if(src.status == "Member")
				src.verbs += typesof(/mob/Espada_Verbs/verb)
				src.verbs -= typesof(/mob/Espada_Leader/verb)
	 leaveespada()
			src.verbs -= typesof(/mob/Espada_Leader/verb)
			src.verbs -= typesof(/mob/Espada_Verbs/verb)*/


mob/Login()
	src.loc = locate(9,9,1)
	src.client.view=8
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.verbs += /mob/vaizard/verb/mask
		src.verbs += /mob/hollow/verb/Devour
		src.verbs += /mob/hollow/verb/Dimention_Rift
		src.verbs += /mob/special/verb/Inner_Mode
		src.verbs += /mob/special/verb/Give_Special_Verb
		src.verbs += /mob/special/verb/Take_Special_Verb
		src.verbs += /mob/special/verb/Fly
		src.verbs += /mob/special/verb/Land
		src.verbs += /mob/troj/verb/Rankers_stats
		src.verbs += /mob/troj/verb/Fair_stats
		src.verbs += /mob/troj/verb/Rebirth_Stats
		src.verbs += /mob/troj/verb/Tick_Lag
		src.verbs += typesof(/mob/Shadow/verb)
		src.verbs += /mob/EJ/verb/Announce_Mute
		src.verbs += /mob/EJ/verb/Announce_UnMute
		src.verbs += /mob/EJ/verb/Make_Espada_Leader
		src.verbs += /mob/EJ/verb/Make_Vaizard_Leader
		src.verbs += /mob/EJ/verb/Edit
		src.GM=7
		world<<"<font size=4><font size=3><font color=white> </font><font color=blue>is now Online!!!!</font>"
mob/Login()
	src.loc = locate(9,9,1)
	src.client.view=8
	if(src.key =="Takishiro")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.verbs += /mob/vaizard/verb/mask
		src.verbs += /mob/shinigami/verb/Soul_Burial
		src.verbs += /mob/hollow/verb/Devour
		src.verbs += /mob/hollow/verb/Dimention_Rift
		src.verbs += /mob/special/verb/Inner_Mode
		src.verbs += /mob/special/verb/Give_Special_Verb
		src.verbs += /mob/special/verb/Take_Special_Verb
		src.verbs += /mob/special/verb/Fly
		src.verbs += /mob/special/verb/Land
		src.verbs += /mob/Astro/verb/Take_Espada
		src.verbs += /mob/Astro/verb/MakeEspada
		src.verbs += /mob/Astro1/verb/Take_Vaizard
		src.verbs += /mob/Astro1/verb/MakeVaizard
		src.verbs += /mob/troj/verb/Rankers_stats
		src.verbs += /mob/troj/verb/Fair_stats
		src.verbs += /mob/troj/verb/Rebirth_Stats
		src.verbs += /mob/troj/verb/Tick_Lag
		src.verbs += typesof(/mob/Shadow/verb)
		src.verbs += /mob/RB/verb/Leave_OrganizationKI
		src.verbs += /mob/RB/verb/Make_MemberKI
		src.verbs += /mob/RB/verb/Make_Co_LeaderKI
		src.verbs += /mob/RB/verb/Make_LeaderKI
		src.verbs += /mob/EJ/verb/Announce_Mute
		src.verbs += /mob/EJ/verb/Announce_UnMute
		src.verbs += /mob/EJ/verb/Make_Espada_Leader
		src.verbs += /mob/EJ/verb/Make_Vaizard_Leader
		src.verbs += /mob/EJ/verb/Edit
		src.verbs += /mob/ER/verb/MakeMemberR
		src.verbs += /mob/ER/verb/MakeCoLeaderR
		src.verbs += /mob/ER/verb/MakeLeaderR
		src.verbs += /mob/ER/verb/LeaveOrganizationR
		src.verbs += /mob/KK/verb/Trans
		usr.overlays -= 'ejorgleaderwings.dmi'
		usr.overlays -= /obj/EJ
		usr.overlays -= /obj/EJ2
		usr.overlays -= 'ejorgleaderwings.dmi'
		usr.overlays -= /obj/EJ
		usr.overlays -= /obj/EJ2
		usr.overlays -= 'ejorgleaderwings.dmi'
		usr.overlays -= /obj/EJ
		usr.overlays -= /obj/EJ2
		usr.overlays -= 'ejorgleaderwings.dmi'
		usr.overlays -= /obj/EJ
		usr.overlays -= /obj/EJ2
		src.GM=8
		world<<"<font size=4><font color=red>Sora </font><font color=blue>is now Online!!!!</font>"


	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.verbs += typesof(/mob/Shadow/verb)
		src.GM=5
		world<<"<font size=3><font color=white><B>"
	if(src.key =="")
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM =5
	if(src.key =="KaitouDark")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.verbs += /mob/Astro/verb/Take_Espada
		src.verbs += /mob/Astro/verb/MakeEspada
		src.verbs += /mob/troj/verb/Tick_Lag
		src.verbs += /mob/Arrancar/verb/Bala
		src.verbs += /mob/EJ/verb/Announce_Mute
		src.verbs += /mob/EJ/verb/Announce_UnMute
		src.verbs += /mob/EJ/verb/Make_Espada_Leader
		src.GM=4
		world<<"<font size=2><font size=3><font color=white>Kaitou has logged in</font>"
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM=5
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/Shadow/verb)
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM=5
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM=5
	if(src.key =="")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.verbs += /mob/Astro/verb/Take_Espada
		src.verbs += /mob/Astro/verb/MakeEspada
		src.verbs += /mob/troj/verb/Tick_Lag
		src.verbs += typesof(/mob/Shadow/verb)
		src.verbs += /mob/Arrancar/verb/Bala
		src.verbs += /mob/EJ/verb/Announce_Mute
		src.verbs += /mob/EJ/verb/Announce_UnMute
		src.verbs += /mob/EJ/verb/Make_Espada_Leader
		src.GM=5
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM=4
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM=4
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.verbs += typesof(/mob/Shadow/verb)
		src.GM=5
	if(src.key == "")
		src.verbs += typesof(/mob/Owner/verb)
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += /mob/special/verb/Ninja_Activate
		src.verbs += /mob/special/verb/Shuriken
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.verbs += typesof(/mob/GM4/verb)
		src.GM=4
	if(src.key == "Pof")
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.GM=2
		world<<"<font size=2><font color=white><font size=3><font color=white> </font><font color=blue> has logged in</font>"
	if(src.key == "")
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.GM=2
		world<<"<font size=2><font color=white> </font><font color=blue> has logged in</font>"
	if(src.key == "")
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.GM=2
		world<<"<font size=2><font color=white><B><font size=3><font color=white> </font><font color=blue>has logged in</font>"
	if(src.key == "")
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.GM=2
		world<<"<font size=2><font color=white><B><font size=3><font color=white> </font><font color=blue>has logged in</font>"
	if(src.key == "Kliffhanger5")
		src.verbs += /mob/special/verb/Aura_On
		src.verbs += typesof(/mob/GM1/verb)
		src.verbs += typesof(/mob/GM2/verb)
		src.verbs += typesof(/mob/GM3/verb)
		src.GM=3
		world<<"<font size=2><font color=white><B><font size=3><font color=white>Azure </font><font color=blue> has logged in</font>"
