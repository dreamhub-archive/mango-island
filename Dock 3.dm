turf
	npc9
		Dock3
		icon = 'dock 1.dmi'
		density = 1
		verb
			Land()
				set src in oview(1)
				switch(alert("Do you want to land at the main land?","Dock","Yes","No"))
					if("Yes")
						usr.icon='player.dmi'
						usr.loc=locate(30,53,1)
						usr << "<B>You land at the mainland"
					if("No")
						usr.loc=locate(3,73,2)
turf
	npc8
		Sailor3
		icon = 'shopkeeper.dmi'
		density = 1
		verb
			Go_Sailing()
				set src in oview(1)
				switch(alert("Do you want to go sail on the open seas?","Sail?","Yes","No"))
					if("Yes")
						usr.icon='ship1.dmi'
						usr.loc=locate(56,89,2)
						usr << "<B>You get on your ship"
					if("No")
						usr.loc=locate(93,43,4)