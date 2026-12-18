mob
	var
		tmp/tourny = 0

var/tournament = 0




mob/Tournament
	verb
		Enter_Tournament()
			set category = "Tournament"
			set name = "Enter Tournament"
			if(usr.tourny == 1)
				usr<<"<font color=white><font face=times new roman><b><u>Your already in the Tournament!</font></b></u>"
				return
			else
				usr.loc=locate(104,90,1)
				usr.tourny=1
				usr.safe=1
				usr<<"<font color=white><font face=times new roman><b>You Joined the Tournament!</font></b>"
		Leave_Tournament()
			set category = "Tournament"
			set name = "Leave Tournament"
			if(usr.tourny == 0)
				usr<<"<font color=white><font face=times new roman><b>Your not in the Tournament!</font></b>"
				return
			else
				usr.loc=locate(44,186,1)
				usr.tourny=0
				usr.safe=1
				usr<<"<font color=white><font face=times new roman><b><u>You Left the Tournament!</font></b></u>"

mob/Owner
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
mob/GM1
	verb
		Tourny_Fix(mob/M as mob in world)
			set category = "GM"
			set name = "Tournament Fix"
			if(M.tourny == 1)
				M.loc=locate(44,186,1)
				M.tourny=0
				M.safe=1
				world << "<b><font color = blue>Info: [usr] has Tournament Fixed [M]."
			else
				return


mob/Logout()
	src.verbs -= new/mob/Tournament/verb/Enter_Tournament()
	src.verbs -= new/mob/Tournament/verb/Leave_Tournament()

turf/Tournament
	Tournament_Safe_Transfer
	Enter()
		if(usr.safe==0)
			usr.safe=1
			usr.loc=locate(102,88,1)
		else
			usr.safe=0
			usr.loc=locate(104,88,1)
