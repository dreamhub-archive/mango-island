turf
	npc10
		Sailor4
		icon = 'shopkeeper.dmi'
		density = 1
		verb
			Go_Sailing()
				set src in oview(1)
				switch(alert("Do you want to go sail on the open seas?","Sail?","Yes","No"))
					if("Yes")
						usr.icon='ship1.dmi'
						usr.loc=locate(5,144,2)
						usr << "<B>You get on your ship"
					if("No")
						usr.loc=locate(24,120,1)