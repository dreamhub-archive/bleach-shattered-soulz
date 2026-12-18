mob
	verb
		Sense_Reiatsu()
			set category = "Fighting"
			var/list/Menu = list()
			for(var/mob/M in world)
				if(M.z == usr.z)
					Menu.Add(M)
			var/mob/M = input("Who do you want to search?","") as null | anything in Menu
			if(!M)return
			if(istype(M,/mob))
			 if(usr.mdefence + usr.mhealth > M.mdefence + usr.mhealth)
     usr << "<b><font color = silver><center>[M] has less vitality than you!"
    else
     usr << "<b><font color = silver><center>[M] has more vitality than you!"
			 if(usr.reiatsu + usr.mrei > M.reiatsu + M.mrei)
     usr << "<b><font color = silver><center>[M] has less spiritual power than you!"
    else
     usr << "<b><font color = silver><center>[M] has more spiritual power than you!"
    if(usr.mattack > M.mattack)
     usr << "<b><font color = silver><center>[M] has less strength than you!"
    else
     usr << "<b><font color = silver><center>[M] has more strength than you!"
    if(usr.x > M.x)
     usr << "<b><font color = silver><center>You sense that he is west of where you are!"
    if(usr.x < M.x)
     usr << "<b><font color = silver><center>You sense that he is east of where you are!"
    if(usr.y < M.y)
     usr << "<b><font color = silver><center>You sense that he is north of where you are!"
    if(usr.y > M.y)
     usr << "<b><font color = silver><center>You sense that he is south of where you are!"

var
	worldC=1
mob/var/OOC=0
mob
	verb
		GM_Help()
		 switch(input("This will send an alert to all GMs, if you use this verb without reason you will be punished. Are you sure you want to use this verb?", text) in list ("Yes","No"))
		  if("Yes")
		   var/msg=input("What do you want to say?","Alert")as text
		   for(var/mob/M in world)
		    if(M.GM)
		     M << "<b><font color = yellow>ALERT: [usr] has alerted us and the reason is [msg]!"
mob
	verb
		Say(msg as text)
		 set name = "Say"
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
			 	if(usr.spamcheck == TRUE)
			 		usr << "<b>Please wait before talking again!"
			 		return
			 	else
			 		usr.spamcheck()
			 		view(usr,8) << "<b><font color=green>[usr]: [msg]"
			 		text2file("[time2text(world.realtime)]:[usr] says, [msg]","log.txt")
mob
 verb
  Who()
   if(usr.who)
    return
  	var/tmp/C = 0
  	var/tmp/G = 0
  	usr.who = 1
  	usr << "<font size=1><b><font color=blue><center>----------------------WHO------------------------"
  	for(var/mob/M in world)
  		if(M.client)
  			C += 1
  			if(M.GM)
  				usr << "<font size=1><b><font color=white>[M.name]([M.key])-{[M.guild_name]}He is a GM"
  				G += 1
  			else
  			 usr << "<font size=1><b><font color=green>[M.name]([M.key])-{[M.guild_name]}{[M.level]}"
  	usr << "<b><font color = yellow>[C] Players Online!"
  	usr<< "<b><font color = purple>[G] GMs Online!"
   sleep(150)
   usr.who = 0
mob
 var
  tmp/who = 0
mob
	var
		number
mob/Astro
	verb
		MakeEspada(mob/M in world)
			set name="Make Espada"
			set category="Espada"
			switch(input("Which Espada # would you like to give?", text) in list ("1", "2", "3", "4", "5","6","7","8","9","10"))
				if("1")
					M.verbs += /mob/flash/verb/Sonido
					M.gotflash = 1
					M.name = "<[M]><b><font color = gray>(Espada #1)[M]"
					M.number="Espada #1"
					M<<"<b>You are now an Espada your Number is 1!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("2")
					M.name = "<[M]><b><font color = gray>(Espada #2)[M]"
					M.number="Espada #2"
					M<<"<b>You are now an Espada your Number is 2!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("3")
					M.name = "<[M]><b><font color = gray>(Espada #3)[M]"
					M.number="Espada #3"
					M<<"<b>You are now an Espada your Number is 3!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("4")
					M.name = "<[M]><b><font color = gray>(Espada #4)[M]"
					M.number="Espada #4"
					M<<"<b>You are now an Espada your Number is 4!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("5")
					M.name = "<[M]><b><font color = gray>(Espada #5)[M]"
					M.number="Espada #5"
					M<<"<b>You are now an Espada your Number is 5!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("6")
					M.name = "<[M]><b><font color = gray>(Espada #6)[M]"
					M.number="Espada #6"
					M<<"<b>You are now an Espada your Number is 6!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("7")
					M.name = "<[M]><b><font color = gray>(Espada #7)[M]"
					M.number="Espada #7"
					M<<"<b>You are now an Espada your Number is 7!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("8")
					M.name = "<[M]><b><font color = gray>(Espada #8)[M]"
					M.number="Espada #8"
					M<<"<b>You are now an Espada your Number is 8!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("9")
					M.name = "<[M]><b><font color = gray>(Espada #9)[M]"
					M.number="Espada #9"
					M<<"<b>You are now an Espada your Number is 9!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
				if("10")
					M.name = "<[M]><b><font color = gray>(Espada #10)[M]"
					M.number="Espada #10"
					M<<"<b>You are now an Espada your Number is 10!!"
					M.race = "Arrancar"
					M.verbs += /mob/espada/verb/Make_Fraccion
					M.rank = "Los Espada"
mob/Astro
	verb
		Take_Espada(mob/M in world)
			set category = "Espada"
			M.rank = "Privaron"
			M.race = "Arrancar"
			M.stype = "Arrancar"
			usr.skill()
mob/Vaizard
	verb
		Vaizard_Hangout()
			set category = "Fighting"
			usr.loc=locate(172,82,1)
mob
	shinigami
		verb
			Soul_Burial(mob/M in get_step(usr,usr.dir))
				set category = "Fighting"
				if(M.race == "Human")
					M.gotburial = 1
					M.talkrace = 1
					M.cankido = 1
					world << "<b><font color = aqua>Race Info: [usr] is now a Shinigami!"
					M.race = "Shinigami"
					M << "<b>Your health got boosted by 500000!"
					M.mhealth += 500000
					M << "<b>Your reiatsu got boosted by 150000!"
					M.mrei += 150000
					M << "<b>Your attack got boosted by 80000!"
					M.mattack += 80000
					M << "<b>Your defence got boosted by 80000!"
					M.mdefence += 80000
					M << "<b>Your reiatsu power got boosted by 20000!"
					M.reiatsu += 20000
					var/obj/sword/B = new/obj/sword
					B.loc = usr
					var/obj/shini/C = new/obj/shini
					C.loc = usr
					M.status = "Member"
					switch(input("What squad do you want to be in?", text) in list ("One","Two","Three","Four","Five","Six","Seven","Eight","Nine","Ten","Eleven","Twelve","Thirteen"))
						if("One")
							M.squad = "One"
						if("Two")
							M.squad = "Two"
						if("Three")
							M.squad = "Three"
						if("Four")
							M.squad = "Four"
						if("Five")
							M.squad = "Five"
						if("Six")
							M.squad = "Six"
						if("Seven")
							M.squad = "Seven"
						if("Eight")
							M.squad = "Eight"
						if("Nine")
							M.squad = "Nine"
						if("Ten")
							M.squad = "Ten"
						if("Eleven")
							M.squad = "Eleven"
						if("Twelve")
							M.squad = "Twelve"
						if("Thirteen")
							M.squad = "Thirteen"
					switch(input("What type of fighting do you prefer?", text) in list ("Melee","Long Ranged","Controlling","Using Effects"))
						if("Melee")
							switch(input("What is your best attribute when fighting?)", text) in list ("Freeze and Kill Your Opponents","Speed and Power","Pure Power","Pure Weapon Power"))
								if("Pure Power")
									M.stype = "Zaraki"
								if("Pure Weapon Power")
									M.stype = "Ikkaku"
								if("Speed and Power")
									M.stype = "Ichigo"
									B.icon = 'ichigoshikai.dmi'
								if("Freeze and Kill Your Opponents")
									M.stype = "Hitsugaya"
						if("Long Ranged")
							switch(input("What is your best attribute when fighting?)", text) in list ("Skewering Multiple Enemies","Ranged Reiatsu Blasts"))
								if("Skewering Multiple Enemies")
									M.stype = "Ichimaru"
									M.bantype = 1
								if("Ranged Reiatsu Blasts")
									M.stype = "Hinamori"
									M.bantype = 1
						if("Controlling")
							switch(input("What is your best attribute when fighting?)", text) in list ("Series of Powerful Strikes","Ripping Your Opponent Apart","Slashing Your Foes With Small Blades"))
								if("Series of Powerful Strikes")
									M.stype = "Renji"
								if("Slashing Your Foes With Small Blades")
									M.stype = "Jiroubou"
									M.bantype = 1
								if("Ripping Your Opponent Apart")
									M.stype = "Byakuya"
						if("Using Effects")
							switch(input("What is your best attribute when fighting?)", text) in list ("Absorbing Your Enemie's Power","Screwing Your Opponents With Effects","Immobilizing The Enemy","Freezing your Opponent For an Long Time"))
								if("Screwing Your Opponents With Effects")
									M.stype = "Mayuri"
								if("Immobilizing The Enemy")
									M.stype = "Kira"
									M.bantype = 1
								if("Absorbing Your Enemie's Power")
									M.stype = "Yumichika"
									M.bantype = 1
								if("Freezing your Opponent For an Long Time")
									M.stype = "Rukia"
				M.skill()
mob
	hollow
		verb
			Devour(mob/M in get_step(usr,usr.dir))
				set category = "Fighting"
				if(M.enemy&&src.race == "Human")
					M.verbs += /mob/hollow/verb/Dimention_Rift
					M.race = "Hollow"
					M.overlays = 0
					M.icon = 'hollow.dmi'
					world << "<b><font color = aqua>Race Info: [src] is now a Hollow!"
					M << "<b>Your health got boosted by 100000!"
					M.mhealth += 100000
					M << "<b>Your reiatsu got boosted by 10000!"
					M.mrei += 10000
					M << "<b>Your attack got boosted by 30000!"
					M.mattack += 30000
					M << "<b>Your defence got boosted by 30000!"
					M.mdefence += 30000
					M << "<b>Your reiatsu power got boosted by 30000!"
					M.reiatsu += 30000
					M.hollowtype = "Normal"
					M.verbs += /mob/hollow/verb/Devour
					M.loc = locate(122,99,3)
					M.safe = 0
					M.deaths += 1
					M.kills += 1
mob
	verb
		Challenge(mob/M in world)
			set category = "Arena"
			set name = "ARENA-Challenge"
			if(M == usr)
				usr<<"You can not Challenge yourself."
				return
			else
				usr.challenge = 1
				M.challenged = 1
				world << "<b>Arena:</b>[M] has been Challenged by [usr]! You have 1 minute to respond!"
				(M) << sound(null)
				sleep(600)
				M<<"Chicken"
				usr<<"They Chickened out."
				M.challenged = 0
				usr.challenge = 0


		Accept(mob/M in world)
			set category = "Arena"
			set name = "ARENA-Accept"
			if(M == usr)
				usr<<"You can not Challenge yourself."
				return
			if(M.challenge == 1)
				if(usr.challenged == 1)
					world << "<b>Arena:</b>[usr] has accepted [M]'s Challenge!"
					M.loc = locate(116,82,6)
					usr.loc = locate(144,82,6)
					M.challenged = 0
					usr.challenge = 0
					(M) << sound(null)
				else
					usr << "They have not Challenged you!"
			else
				usr << "They have not Challenged you!"


		Decline(mob/M in world)
			set category = "Arena"
			set name = "ARENA-Decline"
			if(M.challenge == 1)
				if(usr.challenged == 1)
					world << "<b>Arena:</b>[usr] has declined [M]'s Challenge!"
					usr.challenged = 0
					M.challenge = 0
				else
					usr << "They have not Challenged you!"
			else
				usr << "They have not Challenged you!"


mob/EJ
	verb
		Announce_Mute()
			set category = "GM"
			set name = "Announce Mute"
			world<<"<b> [usr] Muted Announce!"
			announce=1
mob/EJ
	verb
		Announce_UnMute()
			set category = "GM"
			set name = "Announce UnMute"
			world<<"<b> [usr] unmuted Announce!"
			announce=0
		Make_Espada_Leader(mob/M in world)
			M.number="Espada Leader"
			M.verbs += /mob/Astro/verb/Take_Espada
			M.verbs += /mob/Astro/verb/MakeEspada
			M.verbs += /mob/EJ/verb/Make_Espada_Co_Leader
			var/obj/Eleadersuit/A = new/obj/Eleadersuit
			A.loc=M
		Make_Espada_Co_Leader(mob/M in world)
			M.number="Espada Co-Leader"
			M.verbs += /mob/Astro/verb/Take_Espada
			M.verbs += /mob/Astro/verb/MakeEspada
			var/obj/Eleadercosuit/A = new/obj/Eleadercosuit
			A.loc=M
		Make_Vaizard_Leader(mob/M in world)
			M.number="Vaizard Leader"
			M.verbs += /mob/Astro1/verb/Take_Vaizard
			M.verbs += /mob/Astro1/verb/MakeVaizard
			M.verbs += /mob/EJ/verb/Make_Vaizard_Co_Leader
			var/obj/Vleadersuit/A = new/obj/Vleadersuit
			A.loc=M
		Make_Vaizard_Co_Leader(mob/M in world)
			M.number="Vaizard Co-Leader"
			M.verbs += /mob/Astro1/verb/Take_Vaizard
			M.verbs += /mob/Astro1/verb/MakeVaizard
			var/obj/Vcoleadercosuit/A = new/obj/Vcoleadercosuit
			A.loc=M
mob/espada/verb/Make_Fraccion(mob/M in world)
	set category = "Espada"
	var/frac = input("Are you sure you want to make him/her your Fraccion") in list("Yes","No")
	switch(frac)
		if("Yes")
			if(M.race == "Arrancar")
				M.name = "(Fraccion) Of [usr] - [M]"
		if("No")
			return
mob
	verb
		Commit_Suicide()
			usr.loc=locate(44,188,1)
			world << "<font color=blue>[usr] has committed SUICIDE!</font>"


mob/RB
	verb
		Make_LeaderKI(mob/M in world)
			set category = "Organization"
			var/coleader = input("Are you sure you want to make him/her your Leader?") in list("Yes","No")
			switch(coleader)
				if("Yes")
					M.name = "<[M]><b><font color = red>Akatsuki Leader [M]"
					M.verbs += /mob/RB/verb/Make_MemberKI
				if("No")
					return
		Make_MemberKI(mob/M in world)
			set category = "Organization"
			var/member = input("Are you sure you want to make him/her a member?") in list("Yes","No")
			switch(member)
				if("Yes")
					M.name = "<[M]><b><font color = red>Akatsuki [M]"
					M.verbs += /mob/RB/verb/Leave_OrganizationKI
				if("No")
					return
		Make_Co_LeaderKI(mob/M in world)
			set category = "Organization"
			var/coleader = input("Are you sure you want to make him/her your Co-Leader?") in list("Yes","No")
			switch(coleader)
				if("Yes")
					M.name = "<[M]><b><font color = red>Akatsuki Co-Leader [M]"
					M.verbs += /mob/RB/verb/Make_MemberKI
				if("No")
					return
		Leave_OrganizationKI()
			set category = "Organization"
			var/leave = input("Are you sure you want leave?") in list("Yes","No")
			switch(leave)
				if("Yes")
					usr.verbs -= /mob/RB/verb/Leave_OrganizationKI
					usr.verbs -= /mob/RB/verb/Make_MemberKI
				if("No")
					return
mob/ER
	verb
		MakeMemberR(mob/M in world)
			set category = "GM"
			var/member = input("Are you sure you want to make him/her a member?") in list("Yes","No")
			switch(member)
				if("Yes")
					M.name = "<[M]><b><font color = white>Saboneta Member [M]"
					M.verbs += /mob/ER/verb/LeaveOrganizationR
					var/K = new/obj/EJOrgSuit
					K:loc = usr
				if("No")
					return
		MakeCoLeaderR(mob/M in world)
			set category = "GM"
			var/coleader = input("Are you sure you want to make him/her your Co-Leader?") in list("Yes","No")
			switch(coleader)
				if("Yes")
					M.name = "<[M]><b><font color = white>Saboneta Co-Leader [M]"
					M.verbs += /mob/ER/verb/MakeMemberR
					M.verbs += /mob/ER/verb/LeaveOrganizationR
					var/K = new/obj/EJOrgSuit
					K:loc = usr
				if("No")
					return
		MakeLeaderR(mob/M in world)
			set category = "GM"
			var/coleader = input("Are you sure you want to make him/her your Co-Leader?") in list("Yes","No")
			switch(coleader)
				if("Yes")
					M.name = "<[M]><b><font color = white>Saboneta Leader [M]"
					M.verbs += /mob/ER/verb/MakeMemberR
					M.verbs += /mob/ER/verb/MakeCoLeaderR
					M.verbs += /mob/ER/verb/LeaveOrganizationR
					var/K = new/obj/EJOrgSuit
					K:loc = usr
				if("No")
					return
		LeaveOrganizationR()
			set category = "GM"
			var/leave = input("Are you sure you want leave?") in list("Yes","No")
			switch(leave)
				if("Yes")
					usr.verbs -= /mob/ER/verb/LeaveOrganizationR
					usr.verbs -= /mob/ER/verb/MakeMemberR
					usr.overlays -= 'inner hollow suiti suit.dmi'
					usr.overlays -= 'inner hollow suiti suit.dmi'
					usr.overlays -= 'inner hollow suiti suit.dmi'
					usr.overlays -= 'inner hollow suiti suit.dmi'
					for(var/obj/EJOrgSuit/K)
						del K
				if("No")
					return
mob/Astro1
	verb
		MakeVaizard(mob/M in world)
			set name="Make Vaizard"
			set category="Vaizard"
			switch(input("Which Vaizard # would you like to give?", text) in list ("1", "2", "3", "4", "5","6","7","8","9","10"))
				if("1")
					M.name="(Vaizard Knight #1) [M]"
					M.number="Vaizard Knight #1"
					M<<"<b>You are now a Vaizard Knight #1!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("2")
					M.name="(Vaizard Knight #2) [M]"
					M.number="Vaizard Knight #2"
					M<<"<b>You are now a Vaizard Knight #2!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("3")
					M.name="(Vaizard Knight #3) [M]"
					M.number="Vaizard Knight #3"
					M<<"<b>You are now a Vaizard Knight #3!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("4")
					M.name="(Vaizard Knight #4) [M]"
					M.number="Vaizard Knight #4"
					M<<"<b>You are now a Vaizard Knight #4!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("5")
					M.name="(Vaizard Knight #5) [M]"
					M.number="Vaizard Knight #5"
					M<<"<b>You are now a Vaizard Knight #5!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("6")
					M.name="(Vaizard Knight #6) [M]"
					M.number="Vaizard Knight #6"
					M<<"<b>You are now a Vaizard Knight #6!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("7")
					M.name="(Vaizard Knight #7) [M]"
					M.number="Vaizard Knight #7"
					M<<"<b>You are now a Vaizard Knight #7!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("8")
					M.name="(Vaizard Knight #8) [M]"
					M.number="Vaizard Knight #8"
					M<<"<b>You are now a Vaizard Knight #8!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("9")
					M.name="(Vaizard Knight #9) [M]"
					M.number="Vaizard Knight #9"
					M<<"<b>You are now a Vaizard Knight #9!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
				if("10")
					M.name="(Vaizard Knight #10) [M]"
					M.number="Vaizard Knight #10"
					M<<"<b>You are now a Vaizard Knight #10!!"
					M.race = "Vaizard"
					M.rank = "El Poderioso Vaizard"
mob/Astro1
	verb
		Take_Vaizard(mob/M in world)
			set category = "Vaizard"
			M.rank = "Ex Viazard"
			M.race = "Viazard"
			M.stype = "Ex Viazard"
			usr.skill()






