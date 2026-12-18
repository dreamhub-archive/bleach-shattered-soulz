mob/var
	Guild="None"
	Guildrank=""

turf
	LosEspadasGuildHouseEnter//usr.loc = locate(x,y,4)
		icon = 'Door.dmi'
		icon_state = "door"
		density = 1
		Enter(A)
			if(usr.Guild=="Los Espadas")
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						M.loc = locate(189,187,1)
				else
					if(istype(A,/obj/)) del(A)
			else
				usr<<"You Can't Enter The Los Espada Guild House."
turf
	LosEspadasGuildHouseLeave//usr.loc = locate(x,y,4)
		icon = 'Door.dmi'
		icon_state = "door"
		density = 1
		Enter(A)
			if(usr.Guild=="Los Espadas")
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						M.loc = locate(16,188,2)
				else
					if(istype(A,/obj/)) del(A)
			else
				usr<<"You Can't Leave The Los Espada Guild House."
turf
	TheSoulSocietysGuildHouseEnter//usr.loc = locate(x,y,4)
		icon = 'Door.dmi'
		icon_state = "door"
		density = 1
		Enter(A)
			if(usr.Guild=="The Soul Society")
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						M.loc = locate(181,19,4)
				else
					if(istype(A,/obj/)) del(A)
			else
				usr<<"You Can't Enter The Soul Society Guild House."
turf
	TheSoulSocietysGuildHouseLeave//usr.loc = locate(x,y,4)
		icon = 'Door.dmi'
		icon_state = "door"
		density = 1
		Enter(A)
			if(usr.Guild=="The Soul Society")
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						M.loc = locate(172,175,4)
				else
					if(istype(A,/obj/)) del(A)
			else
				usr<<"You Can't Leave The Soul Society Guild House"
turf
	BLADStaffGuildHouseEnter//usr.loc = locate(x,y,4)
		icon = 'Door.dmi'
		icon_state = "door"
		density = 1
		Enter(A)
			if(usr.Guild=="B.L.A.D: Staff")
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						M.loc = locate(47,35,1)
				else
					if(istype(A,/obj/)) del(A)
			else
				usr<<"You Can't Enter The B.L.A.D: Staff Guild House."
turf
	BLADStaffGuildHouseLeave//usr.loc = locate(x,y,4)
		icon = 'Door.dmi'
		icon_state = "door"
		density = 1
		Enter(A)
			if(usr.Guild=="B.L.A.D: Staff")
				if(ismob(A))
					var/mob/M = A
					if(M.client)
						M.loc = locate(47,39,1)
				else
					if(istype(A,/obj/)) del(A)
			else
				usr<<"You Can't Leave The B.L.A.D: Staff Guild House"