mob/verb/AFK()
	set category="Channels"
	switch(alert(usr, "Do You Wish To Turn AFK On Or Off?","AFK?","On","Off"))
		if("On")//If you choose Add...
			world << "<font color = blue>[usr] is now AFK"
		if("Off")//If you choose Remove...
			world << "<font color = red>[usr] is no longer AFK"



mob
	verb
		Send_File(mob/person in view(usr),filez as file)
			set category = "Channels"
			switch(alert(person,"[usr] is trying to send you [filez].  Do you accept the file?","**File Transfer**","Yes","No"))
				if("Yes")
					alert(usr,"[person] accepted the file","File Accepted")
					person<<ftp(filez)
				if("No")
					alert(usr,"[person] declined the file","File Declined")



mob/var
	tmp
		AFK=0
proc
	AutoCheck()
		set background=1
		sleep(pick(18000,24000,27000,30000,36000))//sleep a random amount of time so players can't predict when the next check is
		for(var/mob/M in world)
			M.AFK=1
		world<<"<b><font size=5><font color=red>Auto AFK Checker INITIATED!, \
		please say something into OOC to avoid being booted!"
		sleep(500)
		world<<"<b><font size=5><font color=red>10 seconds until you're kicked if you haven't talked!"
		sleep(100)
		for(var/mob/M in world)
			if(M.AFK)
				world<<"<b>[M] was booted with [round(M.client.inactivity/10)] seconds since last command!"//if the time is 0-3 seconds they are afk training
				del(M)
mob/verb
	AFKCheck()
		for(var/mob/M in world)
			M.AFK=1
		world<<"<b><font size=5><font color=red>AFK Check Initiated, \
		please say something into OOC to avoid being booted!"
		sleep(500)
		world<<"<b><font size=5><font color=red>10 seconds until you're kicked if you haven't talked!"
		sleep(100)
		for(var/mob/M in world)
			if(M.AFK)
				world<<"<b>[M] was booted with [round(M.client.inactivity/10)] seconds since last command!"//if the time is 0-3 seconds they are afk training
				del(M)
	OOC(msg as text)
		if(src.AFK)
			src.AFK=0
			src<<"You have been saved from this AFK check!"
		world<<"<b>(OOC)[src] says: [msg]"