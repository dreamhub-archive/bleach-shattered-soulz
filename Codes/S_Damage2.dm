
obj
 var
  zer = 0


mob
 Zanpakuto_Changer
  icon = 'NPCs.dmi'
  name = "{NPC}Zanpakuto Changer"
  icon_state = "Shinigami"
  npc = 1
  verb
   Talk()
    set category = "NPC's"
				set src in oview(2)
				if(usr.race == "Shinigami")
				 if(usr.level < 1)
				  usr << "<b>You are too weak to change your zanpkauto, please train some more."
				  return
     switch(input("Do you want to change your Zanpakuto?", text) in list ("Yes","No"))
			   if("Yes")
			    usr << "<b><font color = aqua>You are about to change your Zanpakuto type"
      	var/obj/sword/B = new/obj/sword
      	B.loc = usr
	     	var/obj/shini/C = new/obj/shini
	   	  C.loc = usr
	   	  switch(input("What type of fighting do you prefer?", text) in list ("Melee","Long Ranged","Controlling","Using Effects"))
	   	   if("Melee")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Hitsugaya","Ichigo","Zaraki","Ikkaku","Urahara","Ichinose","Shonshui","Yammamoto"))
	         if("Zaraki")
	          usr.stype = "Zaraki"
	         if("Ikkaku")
	          usr.stype = "Ikkaku"
	         if("Ichigo")
	          usr.stype = "Ichigo"
	          B.icon = 'ichigoshikai.dmi'
	         if("Hitsugaya")
	          usr.stype = "Hitsugaya"
	         if("Urahara")
	          usr.stype = "Urahara"
	          usr.bantype = 1
	         if("Shonshui")
	          usr.stype = "Shonshui"
	          usr.bantype = 1
	         if("Yammamoto")
	          usr.stype = "Yammamoto"
	          usr.bantype = 1
	         if("Ichinose")
	          usr.stype = "Ichinose"
	          usr.bantype = 1
	       if("Long Ranged")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Ichimaru","Hinamori"))
          if("Ichimaru")
	          usr.stype = "Ichimaru"
	          usr.bantype = 1
	         if("Hinamori")
	          usr.stype = "Hinamori"
	          usr.bantype = 1
        if("Controlling")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Renji","Byakuya","Jiroubou"))
          if("Renji")
	          usr.stype = "Renji"
	         if("Jiroubou")
	          usr.stype = "Jiroubou"
	          usr.bantype = 1
	         if("Byakuya")
	          usr.stype = "Byakuya"
        if("Using Effects")
	   	    switch(input("What is your best attribute when fighting?)", text) in list ("Yumichika","Mayuri","Kira","Rukia","Tousen"))
	         if("Mayuri")
	          usr.stype = "Mayuri"
	         if("Kira")
	          usr.stype = "Kira"
	          usr.bantype = 1
	         if("Yumichika")
	          usr.stype = "Yumichika"
	          usr.bantype = 1
	         if("Rukia")
	          usr.stype = "Rukia"
	         if("Tousen")
	          usr.stype = "Tousen"
	   	  usr.skill()
