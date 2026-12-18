obj
 var
  worn = 0
obj
 gl
  icon = 'guildleader.dmi'
  pixel_y = 32
obj
 sword
		name = "Zanpakuto"
		icon = 'sword.dmi'
		verb
			Wear()
			 if(usr.shikai)
			  if(usr.stype == "Ichigo")
			   return
			 if(!usr.inbankai)
			  if(!usr.inshikai)
	  			if(src.worn)
		  			src.worn = 0
		  			usr.swordon = 0
			  		usr.overlays -= src.icon
			  		usr.overlays -= src.icon
			  		usr.overlays -= src.icon
			  		usr.overlays -= src.icon
				  else
					  src.worn = 1
					  usr.swordon = 1
					  usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 shini
		name = "Shinigami Suit"
		icon = 'shinigamicloth.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 captain
		name = "Captain Suit"
		icon = 'captainsuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 quincy
		name = "Quincy Suit"
		icon = 'quincysuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 cape
		name = "Cape"
		icon = 'clothcape.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 SuitOne
		name = "SuitOne"
		icon = 'Suit1.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 SuitTwo
		name = "SuitTwo"
		icon = 'Suit2.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 SuitThree
		name = "SuitThree"
		icon = 'Suit3.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Masked
		name = "Masked"
		icon = 'Mask 1.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 mayurimask
		name = "Mayuri Mask"
		icon = 'mayurimask.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothpant
		name = "Pants"
		icon = 'clothpant.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothschooluniform
		name = "School Uniform"
		icon = 'clothschooluniform.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothuraharahat
		name = "Urahara's Hat"
		icon = 'clothuraharahat.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 clothshirt
		name = "Shirt"
		icon = 'clothshirt.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 arrancarsuit
		name = "Arrancar Suit"
		icon = 'arrancarsuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 sunglasses
		name = "Sunglasses"
		icon = 'clothsunglass.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 ninja
		name = "Ninja Suit"
		icon = 'clothninja.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 glasses
		name = "Glasses"
		icon = 'clothglass.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 uraharasuit
		name = "Urahara's Suit"
		icon = 'clothurahara.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 leatherjacket
		name = "Leather Jacket"
		icon = 'clothkariya.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 tousen
		name = "Tousen Goggle"
		icon = 'clothtousen.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

/*obj
 VaizardS
		name = "Normal Vaizard Suit"
		icon = 'Vaizard suit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 VaizardR
		name = "Red Vaizard Suit"
		icon = 'Vaizard suit red.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 VaizardB
		name = "Blue Vaizard Suit"
		icon = 'Vaizard suit blue.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 VaizardG
		name = "Green Vaizard Suit"
		icon = 'Vaizard suit(1).dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 WhiteShiniS
		name = "White Shinigami Suit"
		icon = 'White Shinisuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 VaizardP
		name = "Pink Vaizard Suit"
		icon = 'Vaizard suit pink.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"*/

obj
 Inner_Suit
		name = "Inner Hollow Suit"
		icon = 'WhiteShiniSuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 IchiBankai
		name = "Ichigo's Bankai Cloths"
		icon = 'ichigobankaiclothes.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
   AA1
      icon = 'AA.dmi'
      icon_state = "1"
      layer = 664

obj
   AA
      icon = 'AA.dmi'
      icon_state = ""
      layer = 664

obj
   HalfVai
      icon = 'Vaizardon.dmi'
      icon_state = "1"
      layer = 124

obj
   HalfVaiOff
      icon = 'Vaizardon.dmi'
      icon_state = "2"
      layer = 125

obj
   ArrancarRelease
      icon = '1.dmi'
      icon_state = "0"
      layer = 124

obj
 Half_Vai_Mask
		name = "Half Vaizard Mask"
		icon = 'Vaizard4.dmi'
		icon_state = ""
		layer = 664
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"


obj
 speed
  zer = 1
  icon = '2.dmi'
  icon_state = "1"
  New()
   spawn(rand(5,10))
   del src


/*obj
 rukiadust
  zer = 1
  icon = 'icetrail.dmi'
  New()
   spawn(rand(5,10))
   del src*/

obj
 flowercloak
		name = "Flower Cloak"
		icon = 'clothflowercloak.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask1
		name = "Mask 111"
		icon = '111.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask2
		name = "Mask 222"
		icon = '222.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask3
		name = "Mask 333"
		icon = '333.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask4
		name = "Mask 444"
		icon = '444.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask5
		name = "Mask 555"
		icon = '555.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask6
		name = "Mask 666"
		icon = '666.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask7
		name = "Mask 777"
		icon = '777.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask8
		name = "Mask 888"
		icon = '888.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask9
		name = "Mask 999"
		icon = '999.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask10
		name = "Mask 100"
		icon = '100.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask11
		name = "Mask a"
		icon = 'a.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask12
		name = "Mask b"
		icon = 'b.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask13
		name = "Mask c"
		icon = 'c.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask14
		name = "Mask d"
		icon = 'd.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask15
		name = "Mask e"
		icon = 'e.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask16
		name = "Mask f"
		icon = 'f.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask17
		name = "Mask g"
		icon = 'g.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 Mask18
		name = "Mask h"
		icon = 'h.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit1
		name = "Espada1"
		icon = '1.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit2
		name = "Espada2"
		icon = '2.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit3
		name = "Espada3"
		icon = '3.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit4
		name = "Espada4"
		icon = '4.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit5
		name = "Espada5"
		icon = '5.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit6
		name = "Espada6"
		icon = '6.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit7
		name = "Espada7"
		icon = '7.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit8
		name = "Espada8"
		icon = '8.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit9
		name = "Espada9"
		icon = '9.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit10
		name = "Espada10"
		icon = '10.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit11
		name = "Espada11"
		icon = 'ES.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 EspadaSuit12
		name = "Espada12"
		icon = 'ES1.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"


obj
 arrancarS2
		name = "Arrancar Suit 2"
		icon = 'arrancarsuit2.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 arrancarS3
		name = "Arrancar Suit 3"
		icon = 'arrancarsuit3.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"

obj
 arrancarS4
		name = "Arrancar Suit 4"
		icon = 'arrancarsuit4.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"


obj
 Eleadersuit
		name = "Espada Leader Suit"
		icon = 'AizenSuit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 Eleadercosuit
		name = "Espada Co-Leader Suit"
		icon = 'Ichimaru Espada suit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 BountoSuit
		name = "Bounto Suit"
		icon = 'Bounto Suit fixed.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 InoueSuit
		name = "Inoue Suit"
		icon = 'Inoue Suit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 EJOrgSuit
		name = "Resurection Org Suit"
		icon = 'inner hollow suiti suit.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 Vleadersuit
		name = "Vaizard Leader Suit"
		icon = 'VaizardArmor.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
 Vcoleadercosuit
		name = "Vaizard Co Leader Suit"
		icon = 'VaizardArmor2.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
obj
	byakuwings1
		icon='hakuteiken.dmi'
		icon_state="1"
		pixel_x= -32
obj
	byakuwings2
		icon='hakuteiken.dmi'
		icon_state="2"
		pixel_x= 32
obj
 Scarf
		name = "Scarf"
		icon = 'Scarf.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Js
		name = "Js"
		icon = 'Js.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Fs
		name = "Fs"
		icon = 'Fs.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Shoes
		name = "Shoes"
		icon = 'Feet.dmi'
		verb
			Wear()
				if(src.worn)
					src.worn = 0
					usr.overlays -= src.icon
				else
					src.worn = 1
					usr.overlays += src.icon
			Drop()
				if(src:worn == 1)
					usr << "Not while its being worn."
				if(src:worn == 0)
					src.loc=locate(usr.x,usr.y-1,usr.z)
			Get()
				set src in oview(1)
				src.loc = usr
				usr<<"You picked up a [src]"
obj
 Hougyoku
		name = "Hougyoku"
		icon = 'Hougyoku.dmi'