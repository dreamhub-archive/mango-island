turf
	npc12
		Sailor5
		icon = 'shopkeeper.dmi'
		density = 1
		verb
			Go_Sailing()
				set src in oview(1)
				switch(alert("Do you want to go sail on the open seas?","Sail?","Yes","No"))
					if("Yes")
						usr.icon='ship1.dmi'
						usr.loc=locate(22,93,2)
						usr << "<B>You get on your ship"
					if("No")
						usr.loc=locate(181,181,1)